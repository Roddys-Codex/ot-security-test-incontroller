#!/usr/bin/env bash
# run-zeek-per-pcap.sh
# Creates a 'zeek' directory and, for each PCAP in the current directory,
# creates zeek/<pcap-name>/ and runs Zeek from inside that folder so logs land there.
# Loads scan detection, Modbus analyzer, Modbus memory tracking, and file extraction.
# Processes files with extensions: .pcap and .pcapng (case-insensitive).

set -u  # don't use -e so we continue even if one file fails

ZEEX="/opt/zeek/bin/zeek"
OUTDIR="zeek"

# Resolve Zeek binary
if [ ! -x "$ZEEX" ]; then
  if command -v zeek >/dev/null 2>&1; then
    ZEEX="$(command -v zeek)"
  else
    echo "ERROR: Zeek not found at /opt/zeek/bin/zeek and 'zeek' not in PATH." >&2
    exit 1
  fi
fi

mkdir -p "$OUTDIR"

# Iterate PCAP files in the current directory only
# Handles spaces/newlines in filenames
find . -maxdepth 1 -type f \( -iname '*.pcap' -o -iname '*.pcapng' \) -print0 | \
while IFS= read -r -d '' f; do
  base="$(basename "$f")"
  name="${base%.*}"         # strip extension for directory name
  subdir="$OUTDIR/$name"
  mkdir -p "$subdir"

  # Get absolute path to the pcap so we can run zeek from inside subdir
  if command -v realpath >/dev/null 2>&1; then
    abspcap="$(realpath "$f")"
  else
    abspcap="$PWD/${f#./}"
  fi

  echo "==> Processing: $base"
  (
    cd "$subdir" && \
    "$ZEEX" -Cr "$abspcap" \
      local \
      base/protocols/modbus/main.zeek \
      policy/protocols/modbus/track-memmap.zeek \
      policy/frameworks/files/extract-all-files.zeek
  )
  rc=$?
  if [ "$rc" -ne 0 ]; then
    echo "!! Zeek failed on $base (exit $rc)" | tee -a "$subdir/run.err" >&2
  fi
done

echo "Done. Results under '$OUTDIR/<pcap-name>/'."
