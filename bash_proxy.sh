#!/bin/bash
IP_ADDRESS=$1
PROXY_PORT=$2

if [ -z "$IP_ADDRESS" ] || [ -z "$PROXY_PORT" ]; then
    echo "Usage: $0 <IP_ADDRESS> <PROXY_PORT>"
    exit 1
fi

sudo mkdir -p /etc/systemd/system/docker.service.d
sudo tee /etc/systemd/system/docker.service.d/proxy.conf >/dev/null <<EOF
[Service]
Environment="HTTP_PROXY=socks5://$IP_ADDRESS:$PROXY_PORT"
Environment="HTTPS_PROXY=socks5://$IP_ADDRESS:$PROXY_PORT"
Environment="ALL_PROXY=socks5://127.0.0.1:1080"
Environment="NO_PROXY=localhost,127.0.0.1,::1"

EOF

sudo tee /etc/apt/apt.conf.d/12proxy >/dev/null <<EOF
Acquire::http::Proxy "socks5h://$IP_ADDRESS:$PROXY_PORT/";
Acquire::https::Proxy "socks5h://$IP_ADDRESS:$PROXY_PORT/";
EOF

git config --global http.proxy  "socks5h://$IP_ADDRESS:$PROXY_PORT"
git config --global https.proxy "socks5h://$IP_ADDRESS:$PROXY_PORT"

export ALL_PROXY="socks5h://$IP_ADDRESS:$PROXY_PORT"
export all_proxy="$ALL_PROXY"
export http_proxy="$ALL_PROXY"
export https_proxy="$ALL_PROXY"
export HTTP_PROXY="$ALL_PROXY"
export HTTPS_PROXY="$ALL_PROXY"
export NO_PROXY=localhost,127.0.0.1,::1
export no_proxy="$NO_PROXY"

sudo systemctl daemon-reload
sudo systemctl restart docker

echo "Proxy settings applied successfully"