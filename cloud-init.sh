#!/bin/bash
# Update package list and install NGINX
apt-get update -y
apt-get install -y nginx

# Ensure NGINX starts on boot and is running
systemctl enable nginx
systemctl start nginx

# Create a simple landing page showing the VM hostname
# (Makes it easy to see failover working when one VM shuts down)
echo "<h1>Served from: $(hostname)</h1>" > /var/www/html/index.html
