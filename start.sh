
#!/bin/sh

set -e

export DEBIAN_FRONTEND=noninteractive

echo "Installing dependencies..."

apt-get update
apt-get install -y curl python3 python3-pip

echo "Checking Python..."
python3 --version

echo "Starting agent..."

curl -fsSL "$AGENT_URL/agent/connect.sh?key=$AGENT_KEY" \
| bash -s "$AGENT_URL" "$AGENT_KEY"
