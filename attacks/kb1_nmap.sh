#!/bin/bash
# KB1 - Recon (T1046). Chạy trên Kali, mục tiêu 192.168.60.10
T=192.168.60.10
nmap -sS -sV -O $T                          # ET SCAN phát hiện dấu vân tay của nmap
nmap -sS -p 1-1000 $T                       # quét hàng loạt: ET bỏ sót, luật 1000010 phát hiện/chặn
nmap -sS --scan-delay 300ms -p 1-100 $T     # quét chậm dưới ngưỡng: né được luật
