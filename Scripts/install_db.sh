#!/bin/bash
# ============================================
# install_db.sh
# MariaDB Database — Automated Deployment
# Department: Database/Management
# TechSolutions SARL — Group 3A51
# ============================================

echo "===== MariaDB Installation ====="

# --- Update system ---
sudo apt update -y
sudo apt upgrade -y

# --- Install MariaDB ---
sudo apt install mariadb-server -y

# --- Enable and start MariaDB ---
sudo systemctl enable mariadb
sudo systemctl start mariadb

# --- Configure remote access ---
sudo sed -i 's/bind-address\s*=\s*127.0.0.1/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf

# --- Restart MariaDB ---
sudo systemctl restart mariadb

# --- Create database, tables and users ---
sudo mysql -u root <<EOF

-- Create database
CREATE DATABASE IF NOT EXISTS entreprise_db;
USE entreprise_db;

-- Create main table
CREATE TABLE IF NOT EXISTS employes (
    id    INT AUTO_INCREMENT PRIMARY KEY,
    nom   VARCHAR(50) NOT NULL,
    poste VARCHAR(50) NOT NULL
);

-- Create admin user (full access)
CREATE USER IF NOT EXISTS 'admin_db'@'%' IDENTIFIED BY 'admin1234';
GRANT ALL PRIVILEGES ON entreprise_db.* TO 'admin_db'@'%';

-- Create standard user (read only)
CREATE USER IF NOT EXISTS 'user_db'@'%' IDENTIFIED BY 'user1234';
GRANT SELECT ON entreprise_db.* TO 'user_db'@'%';

-- Apply privileges
FLUSH PRIVILEGES;

EOF

# --- Verify installation ---
echo "===== Verification ====="
sudo systemctl status mariadb --no-pager
sudo mysql -u root -e "SHOW DATABASES;"
sudo mysql -u root -e "USE entreprise_db; SHOW TABLES;"

echo "===== Installation Completed ✅ ====="
echo "Database  : entreprise_db"
echo "Admin user: admin_db / admin1234"
echo "Read user : user_db  / user1234"
echo "Port      : 3306"