#!/bin/bash
# ============================================
# install_apache.sh
# Apache2 Web Server — Automated Deployment
# Department: Web/Marketing
# TechSolutions SARL — Group 3A51
# ============================================

echo "===== Apache2 Installation ====="

# --- Update system ---
sudo apt update -y

# --- Install Apache2 ---
sudo apt install apache2 -y

# --- Create main HTML file ---
echo "<h1>Bienvenue sur mon site !</h1>
<p>Ceci est un site créé automatiquement via un script.</p>
<ul>
  <li>Page 1</li>
  <li>Page 2</li>
  <li>Page 3</li>
</ul>" | sudo tee /var/www/html/index.html

# --- Enable and start Apache ---
sudo systemctl enable apache2
sudo systemctl start apache2

# --- Create VirtualHost on port 8080 ---
sudo tee /etc/apache2/sites-available/monSite.conf > /dev/null <<EOF
Listen 8080
<VirtualHost *:8080>
    ServerAdmin webmaster@localhost
    DocumentRoot /var/www/monSite
    <Directory /var/www/monSite>
        AllowOverride All
        Require all granted
    </Directory>
    ErrorLog \${APACHE_LOG_DIR}/error.log
    CustomLog \${APACHE_LOG_DIR}/access.log combined
</VirtualHost>
EOF

# --- Create site directory and HTML file ---
sudo mkdir -p /var/www/monSite
echo "<h1>Mon VirtualHost fonctionne !</h1>" | sudo tee /var/www/monSite/index.html

# --- Enable site and reload Apache ---
sudo a2ensite monSite.conf
sudo systemctl reload apache2

# --- Verify Apache version ---
apache2 -v

echo "===== Installation Completed ✅ ====="
echo "Access main site   : http://SERVER_IP:80"
echo "Access VirtualHost : http://SERVER_IP:8080"