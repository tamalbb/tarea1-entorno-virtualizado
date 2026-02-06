#!/usr/bin/env bash
set -euo pipefail

echo "=== DIAGNOSTICO INICIAL (Ubuntu Desktop - Cliente) ==="
echo "Fecha/Hora: $(date)"
echo "Hostname: $(hostname)"
echo

echo "--- IPs (IPv4) ---"
ip -4 addr show | awk '
/^[0-9]+: / {iface=$2; gsub(":", "", iface)}
/inet / {print iface " -> " $2}
'
echo

echo "--- Disco ---"
df -h / | awk 'NR==1 || NR==2 {print}'
echo

echo "--- Fin ---"
