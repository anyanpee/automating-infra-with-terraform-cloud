#!/bin/bash
set -e

yum update -y
yum install -y nginx

# Create health check endpoint
mkdir -p /usr/share/nginx/html
echo "healthy" > /usr/share/nginx/html/healthstatus

systemctl enable nginx

echo "Nginx installation complete"
