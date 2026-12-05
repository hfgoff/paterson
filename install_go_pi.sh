#!/usr/bin/env bash
# install_go_pi.sh [version]   e.g. ./upgrade-go.sh 1.27.4  (default: latest)
set -euo pipefail

Ver="${1:-$(curl -fsSL 'https://go.dev/VERSION?m=text' | head -n1)}"
Ver="${Ver#go}"
File="go${Ver}.linux-armv6l.tar.gz"

if [ -x /usr/local/go/bin/go ] && [ "$(/usr/local/go/bin/go env GOVERSION)" = "go${Ver}" ]; then
  echo "Already on go${Ver}"; exit 0
fi

cd /tmp
wget -q "https://go.dev/dl/${File}"
sudo rm -rf /usr/local/go
sudo tar -C /usr/local -xzf "$File"
rm -f "$File"

# add PATH lines only once
grep -q '/usr/local/go/bin' ~/.bashrc || cat >> ~/.bashrc << 'EOF'
export GOPATH=$HOME/go
export PATH=/usr/local/go/bin:$PATH:$GOPATH/bin
EOF

/usr/local/go/bin/go version
