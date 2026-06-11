#!/bin/bash

# Daily Health Check Script
# Author: You 😎
# Date: $(date)

REPORT="/tmp/daily_health_check_$(date +%F).log"
touch $REPORT

echo "===== Daily Health Check Report - $(date) =====" > $REPORT

# 1. Check System Uptime
echo -e "\n--- System Uptime ---" >> $REPORT
uptime >> $REPORT

# 2. Check Disk Usage
echo -e "\n--- Disk Usage ---" >> $REPORT
df -h >> $REPORT

# 3. CPU and Memory Usage
echo -e "\n--- CPU and Memory ---" >> $REPORT
top -b -n1 | head -n 10 >> $REPORT

# 4. Check Service Status
echo -e "\n--- Service Status (nginx, mysql) ---" >> $REPORT
systemctl is-active nginx >> $REPORT
systemctl is-active mysql >> $REPORT

# 5. Ping External Service
echo -e "\n--- Ping External Service (google.com) ---" >> $REPORT
ping -c 4 google.com >> $REPORT

# 6. Check MySQL Connectivity (Replace creds)
echo -e "\n--- MySQL DB Check ---" >> $REPORT
mysql -u root -pYourPassword -e "SHOW DATABASES;" &>> $REPORT

# 7. Check Log Files for Errors
echo -e "\n--- Log Error Scan (/var/log/syslog) ---" >> $REPORT
grep -i "error" /var/log/syslog | tail -n 10 >> $REPORT

# 8. Send or Save Report
echo -e "\nHealth check completed. Report saved at $REPORT"
# You can also email or Slack this report with tools like `mail` or webhook

