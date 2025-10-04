#!/bin/bash

LOG_FILE="${LOG_FILE:-./logs/sysmonitor.log}"  # default if not set

log_info() {
    local msg="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') [INFO] $msg" | tee -a "$LOG_FILE"
}

log_warn() {
    local msg="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') [WARN] $msg" | tee -a "$LOG_FILE"
}

log_error() {
    local msg="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') [ERROR] $msg" | tee -a "$LOG_FILE"
}
