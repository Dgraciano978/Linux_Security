#!/bin/bash

OUTFILE="/tmp/network_check.txt"

echo "------------------------------------------"
echo " Running Network Troubleshooting Script"
echo " Output will also be saved to: $OUTFILE"
echo "------------------------------------------"
echo ""

# Start Log File
echo "Network Troubleshooting Report" > $OUTFILE
echo "------------------------------------------" >> $OUTFILE

# DNS Check
echo "[1/3] Checking DNS settings..."
echo "Checking DNS settings..." >> $OUTFILE
grep -E 'nameserver [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /etc/resolv.conf >> $OUTFILE
echo "✓ DNS check complete."
echo ""

# Permission Check
echo "[2/3] Checking resolv.conf permissions..."
echo "Checking resolv.conf permissions..." >> $OUTFILE
ls -l /etc/resolv.conf >> $OUTFILE
echo "✓ Permission check complete."
echo ""

# Netplan Check
echo "[3/3] Checking Netplan configuration..."
echo "Checking Netplan configuration..." >> $OUTFILE
cat /etc/netplan/*.yaml >> $OUTFILE
echo "✓ Netplan check complete."
echo ""

# Done
echo "------------------------------------------"
echo " Troubleshooting complete!"
echo " View the full report here:"
echo "   $OUTFILE"
echo "------------------------------------------"
