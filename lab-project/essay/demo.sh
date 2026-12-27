#!/bin/bash

# Presentation Demo Script: Network Scan, DB Hijack, and Payload
# Safe to run: This script only echoes text and does not execute real network commands.

# Colors for terminal output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

clear
echo -e "${BLUE}[*] Initiating localized network sweep...${NC}"
sleep 1

# Simulate checking IPs with variable time sleep
for i in {1..9}; do
    echo -e "[-] Checking IP 192.168.0.$i..."
    sleep "0.$((RANDOM % 9 + 1))"
done

# Simulate finding the target
echo -e "${GREEN}[+] Found services on 192.168.0.10!${NC}"
sleep 1
echo -e "${BLUE}[*] Initializing Nmap stealth scan on 192.168.0.10...${NC}"
sleep 2

# Fake Nmap output
echo "Starting Nmap 7.93 ( https://nmap.org ) at $(date '+%Y-%m-%d %H:%M %Z')"
sleep 0.5
echo "Nmap scan report for 192.168.0.10"
echo "Host is up (0.0012s latency)."
echo "Not shown: 999 closed tcp ports"
echo "PORT     STATE SERVICE"
echo -e "${GREEN}3306/tcp open  mysql${NC}"
echo "MAC Address: 00:1A:2B:3C:4D:5E (Unknown)"
echo ""
echo "Nmap done: 1 IP address (1 host up) scanned in 1.42 seconds"
echo ""
sleep 1.5

# Simulate credential brute-forcing
echo -e "${YELLOW}[!] Open MySQL service detected on port 3306.${NC}"
sleep 1
echo -e "${BLUE}[*] Commencing dictionary attack on MySQL service...${NC}"
sleep 1

# Array of fake credential attempts
credentials=("admin:admin" "root:admin" "root:password" "admin:Password" "root:Password")

for cred in "${credentials[@]}"; do
    IFS=':' read -r user pass <<< "$cred"
    echo -e "[-] Trying ${user} : ${pass} ..."
    sleep "0.$((RANDOM % 5 + 3))" 
    
    if [ "$cred" == "root:Password" ]; then
        echo -e "${GREEN}[+] Success! Valid credentials found: ${user} : ${pass}${NC}"
        sleep 1
        break
    else
        echo -e "${RED}[x] Access denied.${NC}"
    fi
done

# Fake MySQL session initiation
echo -e "\n$ mysql -h 192.168.0.10 -u root -pPassword"
sleep 1
echo "Welcome to the MySQL monitor.  Commands end with ; or \g."
echo "Your MySQL connection id is 14"
echo "Server version: 8.0.32 MySQL Community Server - GPL"
echo ""
sleep 1

# Show existing databases
echo -e "mysql> ${GREEN}SHOW DATABASES;${NC}"
sleep 0.8
echo "+--------------------+"
echo "| Database           |"
echo "+--------------------+"
echo "| information_schema |"
echo "| mysql              |"
echo "| performance_schema |"
echo "| phpmyadmin         |"
echo "| stagingDb          |"
echo "+--------------------+"
echo "5 rows in set (0.01 sec)"
echo ""
sleep 1.5

# Switch to the target database
echo -e "mysql> ${GREEN}USE stagingDb;${NC}"
sleep 0.5
echo "Database changed"
echo ""

# Show the tables (just one as requested)
echo -e "mysql> ${GREEN}SHOW TABLES;${NC}"
sleep 0.8
echo "+---------------------+"
echo "| Tables_in_stagingDb |"
echo "+---------------------+"
echo "| accounts            |"
echo "+---------------------+"
echo "1 row in set (0.01 sec)"
echo ""
sleep 1.2

# Inspect the table
echo -e "mysql> ${GREEN}SELECT id, username, role FROM accounts;${NC}"
sleep 1
echo "+----+----------+-------+"
echo "| id | username | role  |"
echo "+----+----------+-------+"
echo "|  1 | admin    | super |"
echo "|  2 | dev_test | user  |"
echo "+----+----------+-------+"
echo "2 rows in set (0.00 sec)"
echo ""
sleep 2

# The drop command
echo -e "mysql> ${RED}DROP DATABASE stagingDb;${NC}"
sleep 1.5
echo "Query OK, 1 row affected (0.14 sec)"
echo ""
sleep 1

# Create the payload database
echo -e "mysql> ${GREEN}CREATE DATABASE hello_world;${NC}"
sleep 1.2
echo "Query OK, 1 row affected (0.05 sec)"
echo ""

# Use the new database
echo -e "mysql> ${GREEN}USE hello_world;${NC}"
sleep 0.5
echo "Database changed"
echo ""

# Create the payload table
echo -e "mysql> ${GREEN}CREATE TABLE hello_world (message VARCHAR(255));${NC}"
sleep 1
echo "Query OK, 0 rows affected (0.08 sec)"
echo ""

# Insert the payload data
echo -e "mysql> ${GREEN}INSERT INTO hello_world VALUES ('git good');${NC}"
sleep 0.8
echo "Query OK, 1 row affected (0.02 sec)"
echo ""

# The grand finale query
echo -e "mysql> ${GREEN}SELECT * FROM hello_world;${NC}"
sleep 1.5
echo "+-----------+"
echo "| message   |"
echo "+-----------+"
echo "| git good  |"
echo "+-----------+"
echo "1 row in set (0.00 sec)"
echo ""
sleep 1

# Exit out
echo -e "mysql> ${GREEN}exit${NC}"
echo "Bye"
echo ""
echo -e "${BLUE}[*] Demo sequence complete. Target neutralized.${NC}"