

#!/bin/bash

echo "===== PASSWORD GENERATOR ====="

read -p "Enter password length: " length

if ! [[ "$length" =~ ^[0-9]+$ ]] || [ "$length" -lt 1 ]; then
    echo "Please enter a valid positive number."
    exit 1
fi

password=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c "$length")

echo "Generated Password: $password"
