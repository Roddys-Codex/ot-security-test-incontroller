#!/usr/bin/env bash
#
# ics_pcap_defender.sh
# Defender-focused PCAP triage for OT/ICS environments (Modbus, OPC UA, ARP/ICMP, HTTP to PLC)
#
# Requirements:
#   - bash, coreutils
#   - tshark (Wireshark CLI)
#
# Usage:
#   ./ics_pcap_defender.sh /path/to/file1.pcap [/path/to/file2.pcap ...]
#
# Output:
#   - For each input PCAP, writes a human-readable report: <pcap>.defense_report.txt
#   - Also writes a machine-readable JSON lines file:   <pcap>.defense_report.ndjson
#
# Notes:
#   - Filters are tuned to the OT testbed described:
#       * Modbus TCP (502, 5020), OPC UA (4840), PLC Web (8080), Historian (8086, 8888)
#   - Heuristics flag reconnaissance (ARP/ICMP sweeps), manipulation (Modbus/OPC UA writes), and impact (PLC uploads).
#

set -euo pipefail

which tshark >/dev/null 2>&1 || { echo "[ERROR] tshark is not installed or not in PATH."; exit 1; }

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <pcap1> [<pcap2> ...]"
  exit 1
fi

hr() { printf '%*s\n' "${COLUMNS:-80}" '' | tr ' ' '-'; }

ts() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }

json_escape() {
  # Escape backslashes and quotes for JSON, and strip control chars
  sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/
//g'
}

for PCAP in "$@"; do
  if [ ! -f "$PCAP" ]; then
    echo "[WARN] File not found: $PCAP" >&2
    continue
  fi

  REPORT_TXT="${PCAP}.defense_report.txt"
  REPORT_JSON="${PCAP}.defense_report.ndjson"
  : > "$REPORT_TXT"
  : > "$REPORT_JSON"

  echo "[$(ts)] Analyzing: $PCAP"
  {
    echo "Defender PCAP Triage Report"
    echo "File: $PCAP"
    echo "Generated: $(ts)"
    hr

    echo "# 1) File Metadata"
    tshark -r "$PCAP" -q -z io,phs 2>/dev/null | sed 's/\x0//g'
    echo
    hr

    echo "# 2) Time Bounds & Packet Count"
    FIRST_TIME=$(tshark -r "$PCAP" -T fields -e frame.time_epoch 2>/dev/null | head -n1)
    LAST_TIME=$(tshark -r "$PCAP" -T fields -e frame.time_epoch 2>/dev/null | tail -n1)
    COUNT=$(tshark -r "$PCAP" 2>/dev/null | wc -l | tr -d '[:space:]')
    echo "Packets: ${COUNT:-0}"
    if [ -n "${FIRST_TIME:-}" ] && [ -n "${LAST_TIME:-}" ]; then
      echo "First Packet (epoch): $FIRST_TIME"
      echo "Last  Packet (epoch): $LAST_TIME"
    fi
    echo
    hr

    echo "# 3) Top Talkers (L3)"
    tshark -r "$PCAP" -q -z ip_hosts,tree 2>/dev/null || true
    echo
    hr

    echo "# 4) Reconnaissance"
    echo "## 4.1 ARP Activity"
    tshark -r "$PCAP" -Y "arp" -T fields -e frame.number -e frame.time -e eth.src -e eth.dst -e arp.opcode -e arp.src.proto_ipv4 -e arp.dst.proto_ipv4 -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    echo "## 4.2 ICMP Echo (Ping)"
    tshark -r "$PCAP" -Y "icmp.type==8 or icmp.type==0" -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e icmp.type -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    echo "## 4.3 Sequential ARP/ICMP (Sweep Heuristic)"
    echo "Heuristic: same src → many dst over short interval"
    tshark -r "$PCAP" -Y "arp or icmp.type==8" -T fields -e frame.time_epoch -e ip.src -e ip.dst -e arp.src.proto_ipv4 -e arp.dst.proto_ipv4 -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    hr

    echo "# 5) Modbus Analysis"
    echo "## 5.1 All Modbus Requests (func codes)"
    tshark -r "$PCAP" -Y "modbus" -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e tcp.srcport -e tcp.dstport -e modbus.func_code -e modbus.reference_num -e modbus.word_cnt -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    echo "## 5.2 Suspicious Modbus Writes (5,6,15,16)"
    tshark -r "$PCAP" -Y 'tcp.port==502 or tcp.port==5020' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e modbus.func_code -e modbus.reference_num -e modbus.word_cnt -e _ws.col.Info 2>/dev/null \
      | awk -F'\t' '{ if ($6 ~ /^(5|6|15|16)$/) print; }' | head -n 200
    echo
    echo "## 5.3 Large Sequential Reads (Mapping/Recon)"
    tshark -r "$PCAP" -Y 'modbus.func_code in {1,2,3,4}' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e modbus.func_code -e modbus.reference_num -e modbus.word_cnt 2>/dev/null | head -n 200
    echo
    hr

    echo "# 6) OPC UA Analysis"
    echo "## 6.1 Session Creation (watch for Anonymous)"
    tshark -r "$PCAP" -Y 'opcua && opcua.ServiceType==CreateSession' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e opcua.UserTokenType -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    echo "## 6.2 Browse (Recon)"
    tshark -r "$PCAP" -Y 'opcua && opcua.ServiceType==Browse' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    echo "## 6.3 Write (Actuator Manipulation)"
    tshark -r "$PCAP" -Y 'opcua && opcua.ServiceType==Write' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    hr

    echo "# 7) PLC Web Interface (HTTP on 8080)"
    echo "## 7.1 Login Attempts"
    tshark -r "$PCAP" -Y 'tcp.port==8080 && http.request' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e http.request.method -e http.request.uri 2>/dev/null | head -n 200
    echo
    echo "## 7.2 Uploads / Program Changes (heuristics)"
    tshark -r "$PCAP" -Y 'tcp.port==8080 && (http.request.method==POST or http.file_data)' -T fields -e frame.number -e frame.time -e ip.src -e ip.dst -e http.request.method -e http.request.uri 2>/dev/null | head -n 200
    echo
    hr

    echo "# 8) ARP Spoofing Indicators"
    echo "Heuristic: multiple ARP replies for same IP from different MACs"
    tshark -r "$PCAP" -Y 'arp.opcode==2' -T fields -e frame.time -e eth.src -e arp.src.proto_ipv4 -e arp.dst.proto_ipv4 -e _ws.col.Info 2>/dev/null | sort | head -n 200
    echo
    hr

    echo "# 9) Timeline (sample)"
    tshark -r "$PCAP" -T fields -e frame.number -e frame.time -e _ws.col.Protocol -e _ws.col.Info 2>/dev/null | head -n 200
    echo
    hr

    echo "# 10) Quick Verdict Heuristics"
    echo "- Recon present if many ARP/ICMP with same src to multiple dst within short window."
    echo "- Suspicious if Modbus writes (5/6/15/16) from non-PLC/HMI sources."
    echo "- Suspicious if OPC UA Write or Anonymous sessions from non-trusted clients."
    echo "- Impact likely if HTTP POST uploads to PLC admin on 8080."
    echo
  } | sed 's/\x0//g' | tee -a "$REPORT_TXT" >/dev/null

  # JSON lines (machine-readable facts)
  # Each section emits a JSON object per row to enable later SIEM correlation.
  # Recon - ARP
  tshark -r "$PCAP" -Y "arp" -T fields \
    -e frame.number -e frame.time_epoch -e eth.src -e eth.dst -e arp.opcode -e arp.src.proto_ipv4 -e arp.dst.proto_ipv4 -e _ws.col.Info 2>/dev/null \
    | while IFS=$'\t' read -r num t srcmac dstmac op srcip dstip info; do
        printf '{"pcap":"%s","section":"arp","frame":"%s","time":"%s","eth_src":"%s","eth_dst":"%s","arp_opcode":"%s","src_ip":"%s","dst_ip":"%s","info":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcmac" | json_escape)" "$(echo "$dstmac" | json_escape)" \
          "$(echo "$op" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" "$(echo "$info" | json_escape)"
      done >> "$REPORT_JSON"

  # Recon - ICMP
  tshark -r "$PCAP" -Y "icmp.type==8 or icmp.type==0" -T fields \
    -e frame.number -e frame.time_epoch -e ip.src -e ip.dst -e icmp.type -e _ws.col.Info 2>/dev/null \
    | while IFS=$'\t' read -r num t srcip dstip icmptype info; do
        printf '{"pcap":"%s","section":"icmp","frame":"%s","time":"%s","src_ip":"%s","dst_ip":"%s","icmp_type":"%s","info":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" \
          "$(echo "$icmptype" | json_escape)" "$(echo "$info" | json_escape)"
      done >> "$REPORT_JSON"

  # Modbus (all)
  tshark -r "$PCAP" -Y "modbus" -T fields \
    -e frame.number -e frame.time_epoch -e ip.src -e ip.dst -e tcp.srcport -e tcp.dstport -e modbus.func_code -e modbus.reference_num -e modbus.word_cnt -e _ws.col.Info 2>/dev/null \
    | while IFS=$'\t' read -r num t srcip dstip sport dport fcode refnum wcnt info; do
        printf '{"pcap":"%s","section":"modbus","frame":"%s","time":"%s","src_ip":"%s","dst_ip":"%s","src_port":"%s","dst_port":"%s","func_code":"%s","ref":"%s","words":"%s","info":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" \
          "$(echo "$sport" | json_escape)" "$(echo "$dport" | json_escape)" "$(echo "$fcode" | json_escape)" "$(echo "$refnum" | json_escape)" "$(echo "$wcnt" | json_escape)" "$(echo "$info" | json_escape)"
      done >> "$REPORT_JSON"

  # OPC UA - CreateSession
  tshark -r "$PCAP" -Y 'opcua && opcua.ServiceType==CreateSession' -T fields \
    -e frame.number -e frame.time_epoch -e ip.src -e ip.dst -e opcua.UserTokenType -e _ws.col.Info 2>/dev/null \
    | while IFS=$'\t' read -r num t srcip dstip tokentype info; do
        printf '{"pcap":"%s","section":"opcua_session","frame":"%s","time":"%s","src_ip":"%s","dst_ip":"%s","user_token_type":"%s","info":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" \
          "$(echo "$tokentype" | json_escape)" "$(echo "$info" | json_escape)"
      done >> "$REPORT_JSON"

  # OPC UA - Browse
  tshark -r "$PCAP" -Y 'opcua && opcua.ServiceType==Browse' -T fields \
    -e frame.number -e frame.time_epoch -e ip.src -e ip.dst -e _ws.col.Info 2>/dev/null \
    | while IFS=$'\t' read -r num t srcip dstip info; do
        printf '{"pcap":"%s","section":"opcua_browse","frame":"%s","time":"%s","src_ip":"%s","dst_ip":"%s","info":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" "$(echo "$info" | json_escape)"
      done >> "$REPORT_JSON"

  # OPC UA - Write
  tshark -r "$PCAP" -Y 'opcua && opcua.ServiceType==Write' -T fields \
    -e frame.number -e frame.time_epoch -e ip.src -e ip.dst -e _ws.col.Info 2>/dev/null \
    | while IFS=$'\t' read -r num t srcip dstip info; do
        printf '{"pcap":"%s","section":"opcua_write","frame":"%s","time":"%s","src_ip":"%s","dst_ip":"%s","info":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" "$(echo "$info" | json_escape)"
      done >> "$REPORT_JSON"

  # HTTP to PLC (8080)
  tshark -r "$PCAP" -Y 'tcp.port==8080 && http.request' -T fields \
    -e frame.number -e frame.time_epoch -e ip.src -e ip.dst -e http.request.method -e http.request.uri 2>/dev/null \
    | while IFS=$'\t' read -r num t srcip dstip method uri; do
        printf '{"pcap":"%s","section":"http8080","frame":"%s","time":"%s","src_ip":"%s","dst_ip":"%s","method":"%s","uri":"%s"}\n' \
          "$(echo "$PCAP" | json_escape)" "$(echo "$num" | json_escape)" "$(echo "$t" | json_escape)" "$(echo "$srcip" | json_escape)" "$(echo "$dstip" | json_escape)" \
          "$(echo "$method" | json_escape)" "$(echo "$uri" | json_escape)"
      done >> "$REPORT_JSON"

  echo "[$(ts)] Wrote: $REPORT_TXT"
  echo "[$(ts)] Wrote: $REPORT_JSON"
done

echo "[$(ts)] Done."
