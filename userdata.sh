#!/bin/bash

# Update packages
apt-get update -y

# Install Nginx
apt-get install -y nginx

# Start and enable Nginx
systemctl start nginx
systemctl enable nginx

# Create a custom web page
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
</head>
<body>
    <h1>Welcome to DevOps</h1>
</body>
</html>
EOF

# Restart Nginx
systemctl restart nginx