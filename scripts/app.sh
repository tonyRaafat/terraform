#!/bin/bash
set -e
apt-get update -y
apt-get install -y docker.io docker-compose-v2 git
systemctl enable --now docker

rm -rf /opt/logging-demo
git clone -q https://github.com/tonyRaafat/logging-api-nestjs.git /opt/logging-demo

cat > /opt/logging-demo/.env <<EOF
INSTANCE_ID=${INSTANCE_ID}
LOKI_URL=http://${LOKI_PRIVATE_IP}:3100/loki/api/v1/push
EOF

cd /opt/logging-demo
docker compose up -d --build
