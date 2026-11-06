#!/bin/bash

SOURCE_DIR="/etc" #source dir
BACKUP_DIR="$HOME/backups" #backup dir

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S") #get time

tar -czf "$BACKUP_DIR/backup_$TIMESTAMP.tar.gz" "$SOURCE_DIR" #backup directory

find "$BACKUP_DIR" -name "backup_*.tar.gz" -mmin +4320 -delete #delete backups older than 3 days
