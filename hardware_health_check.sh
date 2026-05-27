#!/bin/bash

echo "===== SYSTEM HEALTH CHECK ====="
date

echo ""
echo "===== OS AND KERNEL ====="
uname -a
lsb_release -a 2>/dev/null

echo ""
echo "===== CPU INFO ====="
lscpu | head -20

echo ""
echo "===== MEMORY INFO ====="
free -h

echo ""
echo "===== STORAGE INFO ====="
lsblk
df -h

echo ""
echo "===== PCI DEVICES ====="
lspci | grep -Ei "vga|3d|network|ethernet|storage|nvidia|amd|intel"

echo ""
echo "===== NETWORK INFO ====="
ip a | head -40

echo ""
echo "===== FAILED SERVICES ====="
systemctl --failed 2>/dev/null

echo ""
echo "===== RECENT ERROR LOGS ====="
journalctl -p 3 -n 20 --no-pager 2>/dev/null

echo ""
echo "===== CHECK COMPLETE ====="
