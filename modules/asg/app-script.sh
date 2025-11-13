#!/bin/bash
# Update and install Apache/PHP
yum update -y
yum install -y httpd php
systemctl start httpd
systemctl enable httpd

# Create the demo webpage
echo '<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Infra is Live!</title>
    <style>
        body { font-family: "Arial", sans-serif; display: grid; place-items: center; min-height: 90vh; background-color: #f4f4f9; }
        .container { text-align: center; padding: 2rem 4rem; background: #fff; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        h1 { color: #2a9d8f; }
        p { color: #555; font-size: 1.1rem; }
        .ip { color: #e76f51; font-weight: bold; font-family: "Courier New", monospace; }
    </style>
</head>
<body>
    <div class="container">
        <h1>✅ Success! Your 3-Tier Infrastructure is Working!</h1>
        <p>This page is being served from a private EC2 instance, provisioned by Terraform.</p>
        <p>Server Private IP: <span class="ip"><?php echo $_SERVER['SERVER_ADDR']; ?></span></p>
    </div>
</body>
</html>' > /var/www/html/index.php
