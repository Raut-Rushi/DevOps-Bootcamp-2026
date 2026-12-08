#!/bin/bash

LOG_FILE="health.log"

log_message(){
    echo "$(date '+%Y-%m-%d %H:%M:%S')-$1" | tee -a "$LOG_FILE"
}

log_message "========SERVER HEALTH CHECK STARTED========="

#current user
log_message "Current user: $(whoami)"

#Hostname
log_message "Hostname: $(hostname)"

#Date and time
log_message "Date: $(date)"

#disk usage
if command -v df >/dev/null 2>&1; then
    log_message "Disk Usage:"
    df -h | tee -a "$LOG_FILE"
else 
    log_message "ERROR! df command not found"
fi 

#memory usage (Linux)

if command -v free >/dev/null 2>&1; then 
    log_message "Memory Usage:"
    free -h | tee -a "$LOG_FILE"
else
    log_message "Memory command not available"
fi

#Git check

if command -v git >/dev/null 2>&1;
then
    log_message "Git is installed"
else
    log_message "ERROR: Git is not installed"
fi

log_message "======SERVER HEALTH CHECK COMPLETED======"