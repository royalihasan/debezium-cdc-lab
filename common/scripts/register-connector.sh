#!/usr/bin/env bash
# Usage: register-connector.sh path/to/connector.json   (name + config format or flat config)
set -euo pipefail
FILE="$1"; CONNECT_URL="${CONNECT_URL:-http://localhost:8083}"
NAME=$(python3 -c "import json,sys;print(json.load(open('$FILE'))['name'])")
CONFIG=$(python3 -c "import json;d=json.load(open('$FILE'));print(json.dumps(d.get('config',d)))")
curl -fsS -X PUT -H 'Content-Type: application/json' -d "$CONFIG" "$CONNECT_URL/connectors/$NAME/config"
echo
