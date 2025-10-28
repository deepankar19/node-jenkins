#!/bin/bash
# ==========================================
# Node.js + Express + PM2 + Nginx Setup Script
# Works on Ubuntu 20.04/22.04
# ==========================================

# Exit immediately if a command exits with a non-zero status.
set -e

echo "🔄 Updating system packages..."
sudo apt update -y && sudo apt upgrade -y

echo "📦 Installing curl..."
sudo apt install curl -y

echo "📥 Installing Node.js 14.x from NodeSource..."
curl -sL https://deb.nodesource.com/setup_14.x | sudo -E bash -
sudo apt install -y nodejs

echo "✅ Node.js and npm versions:"
node --version && npm --version

echo "📁 Creating sample Node.js app directory..."
mkdir -p /var/www/nodeApp
cd /var/www/nodeApp

echo "📝 Creating app.js file..."
cat <<EOF | sudo tee app.js
const express = require('express')
const app = express()
const port = 3000

app.get('/', (req, res) => {
  res.send('Hello World from Node.js App running behind Nginx + PM2!')
})

app.listen(port, () => {
  console.log(\`Example app listening at http://localhost:\${port}\`)
})
EOF

echo "📦 Installing Express.js..."
sudo npm install express

echo "⚙️ Installing PM2 globally..."
sudo npm install -g pm2

echo "🚀 Starting the app using PM2..."
pm2 start app.js
pm2 startup systemd -u $USER --hp $HOME
pm2 save

echo "🌐 Installing Nginx..."
sudo apt install nginx -y

echo "🧩 Creating Nginx reverse proxy configuration..."
cat <<EOF | sudo tee /etc/nginx/sites-available/nodeApp
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
    }
}
EOF

echo "🔗 Enabling new Nginx site and disabling default..."
sudo ln -s /etc/nginx/sites-available/nodeApp /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

echo "✅ Testing Nginx configuration..."
sudo nginx -t

echo "🔁 Restarting Nginx..."
sudo systemctl restart nginx
sudo systemctl enable nginx

echo "🎉 Setup complete!"
echo "You can now access your app at: http://$(curl -s ifconfig.me)"
