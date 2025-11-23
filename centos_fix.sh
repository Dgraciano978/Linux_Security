#!/bin/bash

OUTFILE="/tmp/group_check.txt"

echo "------------------------------------------"
echo " Running Group Integrity Script"
echo " Output will also be saved to: $OUTFILE"
echo "------------------------------------------"
echo ""

echo "Group Integrity Check" > $OUTFILE
echo "------------------------------------------" >> $OUTFILE

echo "[1/3] Checking /etc/group for broken entries..."
grep -E '::|:[a-zA-Z]*:x:' /etc/group >> $OUTFILE
echo "✓ Group file checked."
echo ""

echo "[2/3] Checking /etc/gshadow for corruption..."
grep -E '::|:[^:]*:[^:]*:' /etc/gshadow >> $OUTFILE
echo "✓ Gshadow file checked."
echo ""

echo "[3/3] Running database integrity tools..."
grpck -r >> $OUTFILE
pwck -r >> $OUTFILE
echo "✓ Integrity tools complete."

echo "------------------------------------------"
echo " Troubleshooting complete!"
echo "   Report saved to: $OUTFILE"
echo "------------------------------------------"
