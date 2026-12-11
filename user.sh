#!/bin/bash

while true
do
    echo "======================"
    echo "     USER MANAGER"
    echo "======================"
    echo "1. Create New User"
    echo "2. Delete User"
    echo "3. List All Users"
    echo "4. Exit"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter username: " username

            if id "$username" &>/dev/null; then
                echo "User already exists!"
            else
                sudo useradd -m "$username"

                if [ $? -eq 0 ]; then
                    echo "User created successfully!"
                    sudo passwd "$username"
                else
                    echo "User creation failed!"
                fi
            fi
            ;;

        2)
            read -p "Enter username to delete: " username

            if id "$username" &>/dev/null; then
                read -p "Are you sure? (yes/no): " confirm

                if [ "$confirm" = "yes" ]; then
                    sudo userdel "$username"
                    echo "User deleted successfully!"
                else
                    echo "Deletion cancelled!"
                fi
            else
                echo "User does not exist!"
            fi
            ;;

        3)
            echo "List of all users:"
            cut -d: -f1 /etc/passwd
            ;;

        4)
            echo "Exiting User Manager..."
            exit 0
            ;;

        *)
            echo "Invalid choice! Try again."
            ;;
    esac

done
