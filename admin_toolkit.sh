#!/bin/bash

REPORT_DIR="./reports"
REPORT_FILE="$REPORT_DIR/admin_report.log"

mkdir -p "$REPORT_DIR"

{
echo "========================================"
echo "LINUX SERVER ADMINISTRATION TOOLKIT"
echo "========================================"
echo ""

echo "SYSTEM INFORMATION"
echo "----------------------------------------"
echo "Hostname:"
hostname

echo ""
echo "Current User:"
whoami

echo ""
echo "Date:"
date

echo ""
echo "Uptime:"
uptime -p

echo ""
echo "USERS"
echo "----------------------------------------"

echo "Logged In Users:"
who

echo ""
echo "Users With Bash Shell:"
grep "/bin/bash" /etc/passwd

echo ""
echo "STORAGE"
echo "----------------------------------------"

echo "Filesystem Usage:"
df -h

echo ""
echo "Top 10 Directories In Home:"
du -sh /home/* 2>/dev/null

echo ""
echo "PROCESSES"
echo "----------------------------------------"

echo "Top 10 CPU Processes:"
ps aux --sort=-%cpu | head

echo ""
echo "Top 10 Memory Processes:"
ps aux --sort=-%mem | head

echo ""
echo "SERVICES"
echo "----------------------------------------"

echo "Running Services:"
systemctl list-units --type=service --state=running | head -20

echo ""
echo "SSH Service Status:"
systemctl status sshd --no-pager

echo ""
echo "LOGS"
echo "----------------------------------------"

echo "Recent SSH Logs:"
journalctl -u sshd -n 20 --no-pager

echo ""
echo "PERMISSIONS"
echo "----------------------------------------"

echo "Permissions Of Important Files:"
ls -l /etc/passwd
ls -l /etc/shadow 2>/dev/null

echo ""
echo "========================================"

} > "$REPORT_FILE"

cat "$REPORT_FILE"