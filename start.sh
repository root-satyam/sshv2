
#!/bin/sh

set -e

echo "Installing curl..."

apt-get update
apt-get install -y curl
apt-get install -y python

echo "Starting agent..."

curl -fsSL "https://trapper-dismantle-jawed.ngrok-free.dev/agent/connect.sh?key=${AGENT_KEY}" \
| bash -s "https://trapper-dismantle-jawed.ngrok-free.dev" "${AGENT_KEY}"
