#!/bin/bash
apt update -y
apt install -y apache2

cat <<EOF > /var/www/html/index.html
<html>
  <head><title>Terraform Multi-Tier App</title></head>
  <body>
    <h1>Welcome to My Terraform Project!</h1>
    <p>This EC2 instance is deployed using Terraform.</p>
  </body>
</html>
EOF

systemctl restart apache2