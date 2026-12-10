#!/bin/bash
yum update -y
yum install -y httpd php php-mysqlnd php-fpm php-json git
systemctl enable httpd
systemctl start httpd
