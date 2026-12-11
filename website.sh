#!/bin/bash

echo "===== WEBSITE CHECKER ====="

read -p "Enter website name (example: google.com): " website

# Add https if not provided
if [[ ! "$website" =~ ^https?:// ]]; then
    website="https://$website"
fi

echo ""
echo "Checking website: $website"

response=$(curl -L -s -o /dev/null \
-w "%{http_code} %{time_total}" \
--connect-timeout 10 "$website")

if [ $? -eq 0 ]; then
    status=$(echo "$response" | awk '{print $1}')
    time=$(echo "$response" | awk '{print $2}')

    if [ "$status" -ge 200 ] && [ "$status" -lt 400 ]; then
        echo "Website Status: ONLINE"
    else
        echo "Website Status: OFFLINE / HTTP ERROR"
    fi

    echo "HTTP Response Code: $status"
    echo "Response Time: $time seconds"
else
    echo "Website Status: OFFLINE"
    echo "Response Time: Connection Failed"
fi
