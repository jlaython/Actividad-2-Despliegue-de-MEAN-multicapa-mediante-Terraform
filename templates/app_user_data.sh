#!/bin/bash
set -euxo pipefail

dnf -y update
dnf -y install nginx nodejs git

mkdir -p /opt/mean-app
cd /opt/mean-app

if [ ! -f package.json ]; then
  npm init -y
fi

npm install express mongoose

cat > /opt/mean-app/server.js <<'EOF'
const express = require("express");
const mongoose = require("mongoose");

const app = express();
const PORT = ${app_port};
const MONGO_URI = "mongodb://${mongodb_private_ip}:${mongodb_port}/meanapp";

mongoose.connect(MONGO_URI)
  .then(() => console.log("MongoDB connected"))
  .catch((err) => console.error("MongoDB connection error:", err.message));

app.get("/", (_req, res) => {
  res.send("MEAN stack app running behind Nginx and ALB");
});

app.listen(PORT, () => {
  console.log("Server listening on port " + PORT);
});
EOF

cat > /etc/systemd/system/mean-app.service <<EOF
[Unit]
Description=MEAN Demo Node.js App
After=network.target

[Service]
Type=simple
WorkingDirectory=/opt/mean-app
ExecStart=/usr/bin/node /opt/mean-app/server.js
Restart=always
RestartSec=5
Environment=NODE_ENV=production

[Install]
WantedBy=multi-user.target
EOF

cat > /etc/nginx/conf.d/mean-app.conf <<EOF
server {
  listen 80;
  server_name _;

  location / {
    proxy_pass http://127.0.0.1:${app_port};
    proxy_http_version 1.1;
    proxy_set_header Host \$host;
    proxy_set_header X-Real-IP \$remote_addr;
    proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto \$scheme;
  }
}
EOF

rm -f /etc/nginx/conf.d/default.conf || true

systemctl daemon-reload
systemctl enable --now mean-app
systemctl enable --now nginx
