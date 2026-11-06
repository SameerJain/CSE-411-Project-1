## CSE 411 Project 1 - Secure System Automation using Bash
Team Group Number: 14
# Members: 

Sameer Jain
Zoe Vander Valk
Tabshir Khandaker

# Script 1: system_audit.sh - Sameer Jain

chmod +x system_audit.sh
./system_audit.sh

cron: crontab -e entry:
0 0 * * * /home/samee/CSE-411-Project-1/system_audit.sh

# Script 2: backup.sh
Description: Backs Up a Directory and Deletes Backups Older Than 3 Days

How to run: 
mkdir -p "$HOME/backups"
chmod +x backup.sh
./backup.sh


Sample output:

<img width="601" height="119" alt="image" src="https://github.com/user-attachments/assets/04d1346c-0271-4a67-a7e3-af8df9586ff2" />


# Script 3: monitor.sh 
Description: Monitors log files, checks disk usage and cpu usage and gives warnings when they are too high
How to run:
chmod +x monitor.sh
./monitor.sh

Sample output:

<img width="1247" height="425" alt="Screenshot From 2026-11-05 23-50-45" src="https://github.com/user-attachments/assets/c21cc04c-e3b2-46a9-a14b-88e5a21393a4" />

<img width="419" height="153" alt="Screenshot From 2026-11-05 23-52-06" src="https://github.com/user-attachments/assets/3e468ea6-1543-4353-a85a-6e395917ef37" />

Sample output:

