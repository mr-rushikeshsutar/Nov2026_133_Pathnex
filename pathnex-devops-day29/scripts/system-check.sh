
#!/bin/bash

echo "======================================"
echo "       PATHNEX SYSTEM MONITORING"
echo "======================================"

# 1. CPU CHECK
echo ""
echo "1. CPU INFORMATION"
echo "--------------------------------------"

top -bn1 | grep "Cpu(s)" || true

# 2. MEMORY CHECK
echo ""
echo "2. MEMORY INFORMATION"
echo "--------------------------------------"

free -h

# 3. DISK CHECK
echo ""
echo "3. DISK INFORMATION"
echo "--------------------------------------"

df -h

# 4. IP ADDRESS CHECK
echo ""
echo "4. IP INFORMATION"
echo "--------------------------------------"

hostname -I

# 5. TOP PROCESS CHECK
echo ""
echo "5. TOP PROCESSES"
echo "--------------------------------------"

ps aux --sort=-%cpu | head -n 6

echo ""
echo "======================================"
echo "     MONITORING COMPLETED"
echo "======================================"
