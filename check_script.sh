#!/bin/bash

echo "=========================================="
echo "    System Security Check: U-15 & U-25    "
echo "=========================================="

echo "[U-15] Checking for files with no owner..."
find / -xdev \( -nouser -o -nogroup \) -ls 2>/dev/null > u15_result.txt

if [ -s u15_result.txt ]; then
	echo "Result: VULNERABLE (Check u15_result.txt)"
else
	echo "Result: SAFE"
fi

echo "-------------------------------------------"

echo "[U-25] Checking for World Writable files..."
find / -xdev -type f -perm -2 -ls 2>/dev/null > u25_result.txt

if [ -s u25_result.txt ];then
	echo "Result: VULERABLE (Check u25_result.txt)"
else
	echo "Result: SAFE"
fi

echo "==========================================="
echo "   Check Completed.                        "
