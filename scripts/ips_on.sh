#!/bin/bash
# Đưa lưu lượng lab vào NFQUEUE 0 cho Suricata (fail-open nhờ --queue-bypass)
set -e
iptables -I DOCKER-USER -s 172.30.0.0/24 -j NFQUEUE --queue-num 0 --queue-bypass
iptables -I DOCKER-USER -d 172.30.0.0/24 -j NFQUEUE --queue-num 0 --queue-bypass
iptables -I INPUT  -s 192.168.60.20 -j NFQUEUE --queue-num 0 --queue-bypass
iptables -I OUTPUT -d 192.168.60.20 -j NFQUEUE --queue-num 0 --queue-bypass
echo "[+] IPS ON"
