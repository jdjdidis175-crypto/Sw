#!/bin/bash
# Generate a random 4-digit PIN
pin=$(od -An -N2 -i /dev/urandom | awk '{print $1 % 10000}' | xargs printf "%04d")
echo "Generated PIN: $pin"
