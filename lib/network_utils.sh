#!/bin/bash
check_network() {
    if ping -c1 google.com &>/dev/null; then
        log_info "Network connectivity: OK"
    else
        log_error "Network connectivity issue"
    fi
}
