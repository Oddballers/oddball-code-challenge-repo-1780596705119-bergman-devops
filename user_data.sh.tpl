#!/bin/bash
set -e

dnf update -y || yum update -y
(dnf install -y httpd) || (yum install -y httpd)

cat > /var/www/html/index.html <<EOF
<html>
  <head><title>${environment} web server</title></head>
  <body>
    <h1>Hello from ${project_name}</h1>
    <p>Environment: ${environment}</p>
    <p>Provisioned with Terraform on AWS.</p>
  </body>
</html>
EOF

systemctl enable httpd
systemctl restart httpd
