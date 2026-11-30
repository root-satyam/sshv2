
#!/bin/sh

set -e

export DEBIAN_FRONTEND=noninteractive

echo "Installing curl and Python..."

apt-get update
apt-get install -y curl python3 python-is-python3 python3-pip

echo "Checking installations..."

curl --version
python --version
python3 --version

echo "Starting agent..."

curl -fsSL "${AGENT_URL}/agent/connect.sh?key=${AGENT_KEY}" \
| bash -s "${AGENT_URL}" "${AGENT_KEY}"
