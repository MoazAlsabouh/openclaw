#!/bin/sh
set -eu

CONFIG_DIR="${OPENCLAW_STATE_DIR:-/home/node/.openclaw}"
CONFIG_FILE="${OPENCLAW_CONFIG_PATH:-$CONFIG_DIR/openclaw.json}"

mkdir -p "$CONFIG_DIR" "$CONFIG_DIR/workspace" /home/node/.config/openclaw

if [ ! -f "$CONFIG_FILE" ]; then
  cat <<'EOF' > "$CONFIG_FILE"
{
  "gateway": {
    "mode": "local"
  }
}
EOF
fi

exec "$@"
