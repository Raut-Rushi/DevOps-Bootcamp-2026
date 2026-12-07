#!/bin/bash

LOG_FILE="health.log"

log_message(){
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"  #
}

log_message "Health check started"

if command -v git >/dev/null 2>&1
then
log_message "Git is installed"
else 
log_message "ERROR! Git is missing"
exit 1

fi 

log_message "Health check completed successfully"

exit 0
