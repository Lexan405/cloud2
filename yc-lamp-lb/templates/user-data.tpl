#cloud-config
package_update: true
packages:
  - apache2
  - php
  - libapache2-mod-php

runcmd:
  - systemctl enable apache2
  - systemctl start apache2
  
  - |
    cat > /var/www/html/index.html << 'EOF'
    <!DOCTYPE html>
    <html>
    <head><title>LAMP Stack</title></head>
    <body style="font-family:sans-serif;text-align:center;padding:40px;background:#f4f6f9;">
      <h1>Instance Group & Load Balancer</h1>
      <img src="${image_url}" alt="Uploaded Image" style="max-width:300px;margin:20px 0;border-radius:8px;box-shadow:0 2px 8px rgba(0,0,0,0.2);">
      <p>Hostname: $(hostname) | IP: $(hostname -I | cut -d' ' -f1)</p>
    </body>
    </html>
    EOF
  
  - echo "OK" > /var/www/html/health.html