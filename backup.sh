
#!/bin/bash

SOURCE_DIR="/etc" # source directory
BACKUP_DIR="$HOME/backups" # backup directory

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Function to create backup
create_backup() {
    tar -czf "$BACKUP_DIR/backup_$TIMESTAMP.tar.gz" "$SOURCE_DIR"
}

# Create backup
create_backup

# Delete backups older than 3 days
for file in "$BACKUP_DIR"/backup_*.tar.gz
do
    if [ -f "$file" ]; then
        AGE=$(( ($(date +%s) - $(stat -c %Y "$file")) / 86400 ))

        if [ "$AGE" -gt 3 ]; then
            rm "$file"
        fi
    fi
done
