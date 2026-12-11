#!/bin/bash

while true
do
    echo "===== AUTO VPN STARTER ====="
    echo "1. Connect VPN"
    echo "2. Disconnect VPN"
    echo "3. Show My IP"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter VPN configuration file path (.ovpn): " config

            if [ -f "$config" ]; then
                echo "Connecting to VPN..."
                sudo openvpn --config "$config" --daemon
                echo "VPN connection command executed."
            else
                echo "Configuration file not found!"
            fi
            ;;

        2)
            echo "Disconnecting VPN..."
            sudo pkill -TERM -x openvpn
            echo "VPN disconnect command executed."
            ;;

        3)
            echo "===== CURRENT IP ADDRESS ====="
            curl -s https://api.ipify.org
            echo
            ;;

        4)
            echo "Exiting VPN Starter..."
            exit 0
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;
    esac

    echo ""
done
