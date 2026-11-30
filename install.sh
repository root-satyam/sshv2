
#!/bin/bash

set -e

echo "Checking dependencies..."

if ! command -v curl >/dev/null 2>&1; then
    echo "Installing curl..."
    apt-get update && apt-get install -y curl
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo "Installing Python3..."
    apt-get update && apt-get install -y python3 python3-pip
fi

if ! command -v bash >/dev/null 2>&1; then
    echo "Bash is required."
    exit 1
fi

echo "All dependencies are ready!"
