#!/bin/bash

# Function: Generate daily HTML report
generate_report() {
    # Create reports directory if missing
    REPORT_DIR="$BASE_DIR/reports"
    mkdir -p "$REPORT_DIR"

    # Create report file with today's date
    REPORT_FILE="$REPORT_DIR/system_report_$(date +%Y%m%d).html"

    # Collect system info
    CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    MEM=$(free | awk '/Mem:/ {printf("%.2f"), $3/$2 * 100}')
    DISK=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    # Services status
    NGINX_STATUS=$(systemctl is-active nginx)
    MYSQL_STATUS=$(systemctl is-active mysql)
    SSH_STATUS=$(systemctl is-active ssh)

    # Network check
    if ping -c 1 google.com &> /dev/null; then
        NETWORK_STATUS="Online"
    else
        NETWORK_STATUS="Offline"
    fi

    # Write HTML report
    cat > "$REPORT_FILE" <<EOF
<html>
<head>
    <title>System Report $(date)</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        h1 { color: #2E86C1; }
        table { border-collapse: collapse; width: 50%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #2E86C1; color: white; }
    </style>
</head>
<body>
    <h1>System Report - $(date +"%Y-%m-%d %H:%M:%S")</h1>
    <table>
        <tr><th>Metric</th><th>Value</th></tr>
        <tr><td>CPU Usage</td><td>${CPU}%</td></tr>
        <tr><td>Memory Usage</td><td>${MEM}%</td></tr>
        <tr><td>Disk Usage</td><td>${DISK}%</td></tr>
        <tr><td>Nginx Status</td><td>${NGINX_STATUS}</td></tr>
        <tr><td>MySQL Status</td><td>${MYSQL_STATUS}</td></tr>
        <tr><td>SSH Status</td><td>${SSH_STATUS}</td></tr>
        <tr><td>Network</td><td>${NETWORK_STATUS}</td></tr>
    </table>
</body>
</html>
EOF
}

# Example call
generate_report
