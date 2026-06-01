#!/bin/bash
set -euxo pipefail

dnf -y update
dnf -y install docker

systemctl enable --now docker

mkdir -p /data/mongodb

docker run -d \
  --name mongodb \
  --restart unless-stopped \
  -p ${mongodb_port}:27017 \
  -v /data/mongodb:/data/db \
  mongo:7
