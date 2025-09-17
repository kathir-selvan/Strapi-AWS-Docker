#!/bin/bash
set -e

# Update and install Docker
yum update -y
amazon-linux-extras install docker -y
service docker start
usermod -a -G docker ec2-user

# Install docker-compose (stable latest)
DOCKER_COMPOSE_PATH=/usr/local/bin/docker-compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o ${DOCKER_COMPOSE_PATH}
chmod +x ${DOCKER_COMPOSE_PATH}

# Create project directory for strapi
mkdir -p /home/ec2-user/strapi
chown ec2-user:ec2-user /home/ec2-user/strapi
cd /home/ec2-user/strapi

# Write docker-compose (idempotent)
cat > docker-compose.yml <<'EOL'
version: '3'
services:
  strapi:
    image: strapi/strapi
    ports:
      - "1337:1337"
    volumes:
      - ./app:/srv/app
EOL

# Start Strapi in background
/usr/local/bin/docker-compose up -d
