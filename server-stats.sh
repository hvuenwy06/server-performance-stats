
#!/bin/bash

echo "========================================="
echo "      SERVER PERFORMANCE STATS"
echo "========================================="
echo ""

# =========================================
# CPU USAGE
# =========================================

echo "CPU Usage:"
top -l 1 | grep "CPU usage" | awk '{print "Used CPU: " $3}'

echo ""

# =========================================
# MEMORY USAGE
# =========================================

echo "Memory Usage:"

vm_stat | perl -ne '
/page size of (\d+) bytes/ and $size=$1;
/Pages active:\s+(\d+)/ and $active=$1;
/Pages wired down:\s+(\d+)/ and $wired=$1;
/Pages occupied by compressor:\s+(\d+)/ and $compressed=$1;
/Pages free:\s+(\d+)/ and $free=$1;
END {
$used = ($active + $wired + $compressed) * $size / 1048576;
$free_mb = $free * $size / 1048576;
$total = $used + $free_mb;
$percent = ($used / $total) * 100;

printf("Total: %.2f MB\n", $total);
printf("Used : %.2f MB\n", $used);
printf("Free : %.2f MB\n", $free_mb);
printf("Usage: %.2f%%\n", $percent);
}'

echo ""

# =========================================
# DISK USAGE
# =========================================

echo "Disk Usage:"
df -h / | awk 'NR==2{
print "Total :", $2
print "Used  :", $3
print "Free  :", $4
print "Usage :", $5
}'

echo ""

# =========================================
# TOP 5 CPU PROCESSES
# =========================================

echo "Top 5 Processes by CPU Usage:"
ps -Ao pid,comm,%cpu,%mem | sort -k3 -nr | head -n 6

echo ""

# =========================================
# TOP 5 MEMORY PROCESSES
# =========================================

echo "Top 5 Processes by Memory Usage:"
ps -Ao pid,comm,%mem,%cpu | sort -k3 -nr | head -n 6

echo ""

# =========================================
# SYSTEM INFO
# =========================================

echo "System Information:"
sw_vers

echo ""

echo "System Uptime:"
uptime

echo ""

echo "Logged In Users:"
who

echo ""

echo "========================================="
echo "        END OF REPORT"
echo "========================================="

