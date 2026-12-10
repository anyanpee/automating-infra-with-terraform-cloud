#!/bin/bash
set -e

yum update -y
yum install -y httpd php php-mysqlnd php-fpm php-json amazon-efs-utils

# Create health check endpoint
mkdir -p /var/www/html
echo "healthy" > /var/www/html/healthstatus

# Pre-create EFS mount point
mkdir -p /var/www/html/wp-content

systemctl enable httpd

echo "WordPress dependencies installation complete"
