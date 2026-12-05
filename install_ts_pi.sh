#!/usr/bin/env bash
# install-tailscale.sh: install Tailscale on a Raspberry Pi and join your tailnet.
# Usage: ./install-tailscale.sh [auth-key]
#   With an auth key (from the Tailscale admin console) it joins without a login prompt.
#   Without one, it prints a login URL to open in a browser.
set -euo pipefail

AUTHKEY="${1:-}"

if ! command -v tailscale >/dev/null 2>&1; then
  curl -fsSL https://tailscale.com/install.sh | sh
fi

sudo systemctl enable --now tailscaled

if [ -n "$AUTHKEY" ]; then
  sudo tailscale up --authkey "$AUTHKEY" --hostname "$(hostname)" --ssh
else
  sudo tailscale up --hostname "$(hostname)" --ssh
fi

tailscale ip -4
