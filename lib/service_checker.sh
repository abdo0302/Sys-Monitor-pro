#!/bin/bash
services=("nginx" "mysql" "ssh")

check_services() {
    for s in "${services[@]}"; do
        if systemctl is-active --quiet "$s"; then
            log_info "Service $s is running"
        else
            log_warn "Service $s is down (may be systemd issue)"
        fi
    done
}
