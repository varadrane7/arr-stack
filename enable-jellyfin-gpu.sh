#!/usr/bin/env bash
# One-time: register the NVIDIA runtime with Docker (jellyfin uses `runtime: nvidia`), then start jellyfin.
# Run with: sudo bash ~/coding/arr-stack/enable-jellyfin-gpu.sh
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "run with sudo"; exit 1; }
nvidia-ctk runtime configure --runtime=docker   # writes /etc/docker/daemon.json
systemctl restart docker                         # other containers come back (restart: unless-stopped)
cd /home/varadrane7/coding/arr-stack && docker compose up -d jellyfin
docker ps --format '{{.Names}}\t{{.Status}}' | sort
