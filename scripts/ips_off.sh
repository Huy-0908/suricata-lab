#!/bin/bash
# Gỡ các luật NFQUEUE, trả lab về trạng thái không có IPS
iptables -D DOCKER-USER -s 172.30.0.0/24 -j NFQUEUE --queue-num 0 --queue-bypass 2>/dev/null
iptables -D DOCKER-USER -d 172.30.0.0/24 -j NFQUEUE --queue-num 0 --queue-bypass 2>/dev/null
iptables -D INPUT  -s 192.168.60.20 -j NFQUEUE --queue-num 0 --queue-bypass 2>/dev/null
iptables -D OUTPUT -d 192.168.60.20 -j NFQUEUE --queue-num 0 --queue-bypass 2>/dev/null
echo "[+] IPS OFF"
