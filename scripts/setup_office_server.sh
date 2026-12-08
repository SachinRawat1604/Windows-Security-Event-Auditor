#!/bin/bash
# setup_office_server.sh - Provisions a small-office Ubuntu Intranet & File Server

set -e

echo "=========================================="
echo "   SMALL-OFFICE SERVER DEPLOYMENT"
echo "=========================================="

# 1. Update package index
echo "[1/5] Updating system package lists..."
apt-get update -y

# 2. Install Nginx (Intranet) and Samba (Shared Network Drive)
echo "[2/5] Installing Nginx web server and Samba file sharing..."
apt-get install -y nginx samba ufw

# 3. Create Shared Operations Directory & Intranet Landing Page
echo "[3/5] Configuring shared folder (/srv/office_share) and intranet page..."
mkdir -p /srv/office_share
chmod 2775 /srv/office_share

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head><title>Office IT Intranet Portal</title></head>
<body>
  <h1>Internal IT Operations Portal</h1>
  <p>Server Status: <strong>ONLINE</strong></p>
  <p>Shared Drive Path: <code>\\\\192.168.10.10\\office_share</code></p>
  <p>IT Helpdesk Ext: 404 | Printer IP: 192.168.10.50</p>
</body>
</html>
EOF

# 4. Configure Host Firewall (Allow SSH, HTTP, and Samba)
echo "[4/5] Applying UFW firewall rules..."
ufw allow OpenSSH
ufw allow 'Nginx HTTP'
ufw allow Samba
ufw --force enable

# 5. Enable & Verify Services
echo "[5/5] Enabling services on boot..."
systemctl enable nginx smbd
systemctl restart nginx smbd

echo "=========================================="
echo "SUCCESS: Office server deployed!"
echo "Verify Nginx: systemctl status nginx"
echo "Verify Samba: systemctl status smbd"
echo "=========================================="
