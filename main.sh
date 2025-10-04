#!/bin/bash
# Main entry for SysMonitor-Pro (Ubuntu-ready)

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$BASE_DIR/config"
LIB_DIR="$BASE_DIR/lib"
LOG_DIR="$BASE_DIR/logs"
REPORT_DIR="$BASE_DIR/reports"

# Load configs
source "$CONFIG_DIR/settings.conf"
source "$CONFIG_DIR/thresholds.conf"

# Load libs
source "$LIB_DIR/logger.sh"
source "$LIB_DIR/system_monitor.sh"
source "$LIB_DIR/process_manager.sh"
source "$LIB_DIR/service_checker.sh"
source "$LIB_DIR/network_utils.sh"

# Create directories if missing
mkdir -p "$LOG_DIR" "$REPORT_DIR"

log_info "SysMonitor-Pro started"

while true; do
    monitor_system
    manage_processes
    check_services
    check_network
    sleep "$INTERVAL"
done
