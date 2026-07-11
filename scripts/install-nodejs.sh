#!/bin/bash
set -euo pipefail

#################################################
# Log everything
#################################################

exec > >(tee /var/log/user-data.log)
exec 2>&1

echo "===== Starting Node.js Application Setup ====="

#################################################
# Variables
#################################################

NODE_VERSION=22
APP_USER="nodeapp"
APP_GROUP="nodeapp"
APP_NAME="nodeapp"

APP_DIR="/opt/express-hello-world"
REPO_URL="https://github.com/render-examples/express-hello-world.git"
BRANCH="main"

#################################################
# Install dependencies
#################################################

apt-get update -y

apt-get install -y \
    curl \
    git \
    ca-certificates

#################################################
# Install Node.js
#################################################

if ! command -v node >/dev/null 2>&1; then
    echo "Installing Node.js..."

    curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash -

    apt-get install -y nodejs
else
    echo "Node.js already installed."
fi

echo "Node Version : $(node -v)"
echo "NPM Version  : $(npm -v)"

#################################################
# Create application user
#################################################

if ! id "$APP_USER" >/dev/null 2>&1; then
    echo "Creating application user..."

    useradd \
        --system \
        --create-home \
        --shell /usr/sbin/nologin \
        "$APP_USER"
else
    echo "User already exists."
fi

#################################################
# Clone or update repository
#################################################

if [ ! -d "$APP_DIR/.git" ]; then
    echo "Cloning repository..."

    rm -rf "$APP_DIR"

    git clone "$REPO_URL" "$APP_DIR"
else
    echo "Repository already exists."

    cd "$APP_DIR"

    git fetch origin
    git reset --hard "origin/$BRANCH"
fi

#################################################
# Set permissions
#################################################

chown -R "$APP_USER:$APP_GROUP" "$APP_DIR"

#################################################
# Install application dependencies
#################################################

echo "Installing npm packages..."

cd "$APP_DIR"

runuser -u "$APP_USER" -- npm install

#################################################
# Create systemd service
#################################################

cat > /etc/systemd/system/${APP_NAME}.service <<EOF
[Unit]
Description=Node.js Express Application
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=${APP_USER}
Group=${APP_GROUP}
WorkingDirectory=${APP_DIR}
ExecStart=/usr/bin/npm start
Restart=always
RestartSec=5
Environment=NODE_ENV=production

[Install]
WantedBy=multi-user.target
EOF

#################################################
# Enable and start service
#################################################

systemctl daemon-reload
systemctl enable ${APP_NAME}
systemctl restart ${APP_NAME}

#################################################
# Verify
#################################################

echo ""
echo "===== Service Status ====="

systemctl --no-pager --full status ${APP_NAME}

echo ""
echo "===== Installation Complete ====="

echo "Application : ${APP_NAME}"
echo "Repository  : ${REPO_URL}"
echo "Directory   : ${APP_DIR}"
echo "User        : ${APP_USER}"
echo "Node.js     : $(node -v)"
echo "NPM         : $(npm -v)"

echo ""
echo "Useful commands:"
echo "systemctl status ${APP_NAME}"
echo "systemctl restart ${APP_NAME}"
echo "journalctl -u ${APP_NAME} -f"