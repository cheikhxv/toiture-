#!/bin/bash
cd /home/ubuntu/belgian-roof-pro
nohup python3 -m http.server 8000 > /tmp/server.log 2>&1 &
echo $! > /tmp/server.pid
sleep 2
echo "Server started on port 8000"
echo "PID: $(cat /tmp/server.pid)"
ps aux | grep "http.server" | grep -v grep
