#!/bin/bash
REPORT_DIR="$HOME/audit_reports" # reports
REPORT="$REPORT_DIR/audit_$(date +%Y-%m-%d_%H-%M).txt"  # new file each run, e.g. audit_2026-11-05_22-30.txt
AUTH_LOG="/var/log/auth.log"
MAX_FAILED=5 # could be whatever u want 
check_users() {
    echo "logged-in are " >> "$REPORT"
    who >> "$REPORT" #lists everyone currently logged on
    for user in $(who | cut -d' ' -f1); do
        echo "$user" >> "$REPORT"
    done
}

# 2. The last 10 logins
check_last_logins() {
    echo "" >> "$REPORT"
    echo "Last 10 Logins" >> "$REPORT"
    last -n 10 >> "$REPORT"
}

check_failed_logins() {
    echo "" >> "$REPORT"
    echo "Failed Logins" >> "$REPORT"

    failed=$(grep -c "Failed password" "$AUTH_LOG" 2>/dev/null)
    failed=${failed:-0}
    echo "fails: $failed" >> "$REPORT"


    if [ "$failed" -gt "$MAX_FAILED" ]; then
        echo "Lockout" >> "$REPORT"
    else
        echo "ok" >> "$REPORT"
    fi
}

view_port() {
    echo "" >> "$REPORT"
    ss -tuln >> "$REPORT"
}

main() {
    mkdir -p "$REPORT_DIR"  

    echo "script 1" > "$REPORT"
    echo "$(hostname)" >> "$REPORT"
    echo "" >> "$REPORT"

    check_users
    check_last_logins
    check_failed_logins
    view_port

    echo "saved in $REPORT"
}
main