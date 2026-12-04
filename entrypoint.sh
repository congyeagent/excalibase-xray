#!/bin/sh
set -e
PORT="${PORT:-8080}"
UUID="${XRAY_UUID:-}"
if [ -z "$UUID" ]; then
  echo "XRAY_UUID env var is not set" >&2
  exit 1
fi
cat > /etc/xray/config.json <<EOF
{
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": $PORT,
      "protocol": "vless",
      "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
      "streamSettings": {"network": "ws", "wsSettings": {"path": "/$UUID"}}
    }
  ],
  "log": {"loglevel": "warning"},
  "outbounds": [{"protocol": "freedom", "settings": {}}]
}
EOF
exec xray -config /etc/xray/config.json
