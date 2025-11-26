#!/bin/bash
echo "===== Hello from inside the container ====="
echo
echo "1) Print working directory (pwd):"
pwd
echo
echo "2) List files (ls -al):"
ls -al
echo
echo "3) Show disk usage (df -h):"
df -h / 2>/dev/null || echo "df not supported"
echo
echo "4) Show running processes (ps aux | head):"
ps aux | head -n 10
echo
echo "5) Show environment variables (env | sort | head):"
env | sort | head -n 20
echo
echo "6) Network interfaces (ip -c addr || ifconfig):"
ip -c addr || ifconfig
echo
echo "7) Create and read a file:"
echo "This is a demo file inside the container" > demo.txt
cat demo.txt
echo
echo "8) Show Git version (git --version):"
git --version
echo
echo "Script finished. Keep the container interactive if you want to explore more."
/bin/bash
