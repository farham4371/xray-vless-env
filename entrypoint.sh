#!/bin/sh
set -e
UUID="${XRAY_UUID:-00000000-0000-0000-0000-000000000000}"
cat > /etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": 8080,
    "protocol": "vless",
    "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
    "streamSettings": {"network": "ws", "wsSettings": {"path": "/vless"}}
  }],
  "outbounds": [{"protocol": "freedom"}]
}
EOF
exec /usr/bin/xray -config /etc/xray/config.json
