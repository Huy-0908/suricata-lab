#!/bin/bash
# Cập nhật bộ luật ET Open và nạp lại không cần restart (TCVN 7.2.1.5)
LOG="$(cd "$(dirname "$0")/.." && pwd)/logs/rule-update.log"
{ echo "=== $(date) ==="
  docker exec --user suricata suricata suricata-update -f
  docker exec suricata suricatasc -c reload-rules
} >> "$LOG" 2>&1
