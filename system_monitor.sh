
#!/bin/bash

# Maha - Linux System Monitor

REPORT_DIR="reports"
REPORT_FILE="$REPORT_DIR/system-report-$(date +%Y%m%d-%H%M%S).txt"

# Create reports directory if it does not exist
mkdir -p "$REPORT_DIR"

# Generate system health report
{
    echo "=================================="
    echo "       LINUX SYSTEM HEALTH REPORT"
    echo "=================================="

    echo ""
    echo "Report Date:"
    date

    echo ""
    echo "System Hostname:"
    hostname

    echo ""
    echo "Operating System:"
    uname -a

    echo ""
    echo "System Uptime:"
    uptime

    echo ""
    echo "Memory Usage:"
    free -h

    echo ""
    echo "Disk Usage:"
    df -h

    echo ""
    echo "=================================="
    echo "       END OF REPORT"
    echo "=================================="

} > "$REPORT_FILE"

echo "System health report generated successfully!"
echo "Report saved at: $REPORT_FILE"
