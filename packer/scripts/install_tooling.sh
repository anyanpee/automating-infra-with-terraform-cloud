#!/bin/bash
set -e

yum update -y
yum install -y httpd php php-mysqlnd php-fpm php-json git

# Create health check endpoint
mkdir -p /var/www/html
echo "healthy" > /var/www/html/healthstatus

systemctl enable httpd

echo "Tooling dependencies installation complete"
