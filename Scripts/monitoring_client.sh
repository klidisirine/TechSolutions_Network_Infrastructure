#!/bin/bash
# ============================================
# monitoring_client.sh
# Node Exporter — Client Installation
# Department: Supervision IT1/IT2
# TechSolutions SARL — Group 3A51
# ============================================

echo "===== Node Exporter Client Setup ====="

# --- Update system ---
sudo apt update -y
sudo apt install -y wget tar

# --- Create node_exporter user ---
sudo useradd --no-create-home --shell /bin/false node_exporter || true

# --- Download Node Exporter ---
cd /tmp || exit
wget https://github.com/prometheus/node_exporter/releases/download/v1.8.0/node_exporter-1.8.0.linux-amd64.tar.gz
tar xvf node_exporter-1.8.0.linux-amd64.tar.gz

# --- Copy binary ---
sudo cp node_exporter-1.8.0.linux-amd64/node_exporter /usr/local/bin/
sudo chown node_exporter:node_exporter /usr/local/bin/node_exporter

# --- Create Node Exporter service ---
sudo tee /etc/systemd/system/node_exporter.service > /dev/null <<EOF
[Unit]
Description=Node Exporter
Wants=network-online.target
After=network.target

[Service]
User=node_exporter
Group=node_exporter
Type=simple
ExecStart=/usr/local/bin/node_exporter

[Install]
WantedBy=multi-user.target
EOF

# --- Enable and start service ---
sudo systemctl daemon-reload
sudo systemctl enable node_exporter
sudo systemctl start node_exporter

# --- Verify service ---
echo "===== Service Status ====="
sudo systemctl status node_exporter --no-pager

echo "===== Installation Completed ✅ ====="
echo "Access : http://CLIENT_IP:9100/metrics"
```
