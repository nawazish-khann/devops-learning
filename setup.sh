#!/bin/bash
set -e

echo "Updating packages..."
apt update -y

echo "Installing nginx..."
apt install -y nginx
systemctl enable --now nginx

echo "Writing web page..."
cat > /var/www/html/index.html <<HTML
<h1>Hello! Ye Nawazish ka DevOps server hai</h1>
<p>Server: $(hostname)</p>
<p>Private IP: $(hostname -I)</p>
<p>Deployed at: $(date)</p>
HTML

echo "Done! Website ready."
