#!/bin/bash
# Author: Nishant Ahlawat (Roll No: <Your Roll Number>)
# Description: Generates a formatted system information report.

NAME="Nishant Ahlawat"
ROLL_NO="<Your Roll Number>"
CURRENT_DATE=$(date)

echo "============================================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $CURRENT_DATE"
echo "============================================================"

# CPU model and number of cores (from lscpu)
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
echo ""
echo "[CPU Information]"
echo "Model : $CPU_MODEL"
echo "Cores : $CPU_CORES"

# Total and used memory (using free -h and awk)
echo ""
echo "[Memory Usage]"
free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s\n", $2, $3}'

# Top 3 processes by CPU usage (using ps, sort, head)
echo ""
echo "[Top 3 Processes by CPU Usage]"
ps aux | head -n 1
ps aux | tail -n +2 | sort -k3 -rn | head -n 3

echo ""
echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
