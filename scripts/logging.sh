#!/bin/bash
set -e
apt-get update -y
apt-get install -y docker.io docker-compose-v2
systemctl enable --now docker

mkdir -p /opt/logging

cat > /opt/logging/docker-compose.yml <<'EOF'
services:
  loki:
    image: grafana/loki:3.5.0
    command: -config.file=/etc/loki/config.yml
    ports: ["3100:3100"]
    volumes:
      - ./loki-config.yml:/etc/loki/config.yml:ro
      - loki-data:/loki
    restart: unless-stopped
  grafana:
    image: grafana/grafana:12.1.1
    ports: ["3000:3000"]
    environment:
      GF_SECURITY_ADMIN_PASSWORD: admin
    volumes:
      - grafana-data:/var/lib/grafana
    restart: unless-stopped
volumes:
  loki-data:
  grafana-data:
EOF

cat > /opt/logging/loki-config.yml <<'EOF'
auth_enabled: false
server:
  http_listen_port: 3100
common:
  path_prefix: /loki
  storage:
    filesystem:
      chunks_directory: /loki/chunks
      rules_directory: /loki/rules
  replication_factor: 1
  ring:
    kvstore:
      store: inmemory
schema_config:
  configs:
    - from: 2024-01-01
      store: tsdb
      object_store: filesystem
      schema: v13
      index:
        prefix: index_
        period: 24h
limits_config:
  allow_structured_metadata: true
EOF

cd /opt/logging
docker compose up -d
