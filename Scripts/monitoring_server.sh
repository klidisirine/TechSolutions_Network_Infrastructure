#!/bin/bash
# ============================================
# monitoring_server.sh
# Prometheus + Grafana + Node Exporter
# Department: Supervision IT1/IT2
# TechSolutions SARL — Group 3A51
# ============================================

echo "===== Monitoring Server Setup ====="
echo "===== Prometheus + Grafana + Node Exporter ====="

# --- Update system ---
sudo apt update -y && sudo apt upgrade -y

# --- Install required packages ---
sudo apt install -y wget curl tar apt-transport-https software-properties-common

# ============================================
# PROMETHEUS INSTALLATION
# ============================================

# --- Create prometheus user ---
sudo useradd --no-create-home --shell /bin/false prometheus || true

# --- Create directories ---
sudo mkdir -p /etc/prometheus
sudo mkdir -p /var/lib/prometheus

# --- Download Prometheus ---
cd /tmp || exit
wget https://github.com/prometheus/prometheus/releases/download/v2.52.0/prometheus-2.52.0.linux-amd64.tar.gz
tar xvf prometheus-2.52.0.linux-amd64.tar.gz

# --- Copy binaries ---
sudo cp prometheus-2.52.0.linux-amd64/prometheus /usr/local/bin/
sudo cp prometheus-2.52.0.linux-amd64/promtool /usr/local/bin/
sudo cp -r prometheus-2.52.0.linux-amd64/consoles /etc/prometheus
sudo cp -r prometheus-2.52.0.linux-amd64/console_libraries /etc/prometheus

# --- Set permissions ---
sudo chown -R prometheus:prometheus /etc/prometheus /var/lib/prometheus
sudo chown prometheus:prometheus /usr/local/bin/prometheus /usr/local/bin/promtool

# --- Create Prometheus config ---
sudo tee /etc/prometheus/prometheus.yml > /dev/null <<EOF
global:
  scrape_interval: 15s
  evaluation_interval: 15s

alerting:
  alertmanagers:
    - static_configs:
        - targets:
          # - alertmanager:9093

rule_files:
  # - "first_rules.yml"
  # - "second_rules.yml"

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets: ["localhost:9090"]

  - job_name: "node_exporter"
    static_configs:
      - targets:
          - "10.10.40.15:9100"
          - "10.10.40.17:9100"
          - "10.10.0.5:9100"
          - "10.10.48.5:9100"
          - "10.10.50.5:9100"
          - "10.10.32.19:9100"
          - "10.10.32.15:9100"
EOF

# --- Create Prometheus service ---
sudo tee /etc/systemd/system/prometheus.service > /dev/null <<EOF
[Unit]
Description=Prometheus Monitoring
Wants=network-online.target
After=network-online.target

[Service]
User=prometheus
Group=prometheus
Type=simple
ExecStart=/usr/local/bin/prometheus \
  --config.file=/etc/prometheus/prometheus.yml \
  --storage.tsdb.path=/var/lib/prometheus \
  --web.console.templates=/etc/prometheus/consoles \
  --web.console.libraries=/etc/prometheus/console_libraries

[Install]
WantedBy=multi-user.target
EOF

# ============================================
# NODE EXPORTER INSTALLATION (SERVER)
# ============================================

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

# ============================================
# GRAFANA INSTALLATION
# ============================================

# --- Add Grafana repository ---
wget -q -O - https://packages.grafana.com/gpg.key | sudo apt-key add -
echo "deb https://packages.grafana.com/oss/deb stable main" | sudo tee /etc/apt/sources.list.d/grafana.list

# --- Install Grafana ---
sudo apt update -y
sudo apt install -y grafana

# ============================================
# START AND ENABLE ALL SERVICES
# ============================================

sudo systemctl daemon-reexec
sudo systemctl daemon-reload

sudo systemctl enable prometheus
sudo systemctl start prometheus

sudo systemctl enable node_exporter
sudo systemctl start node_exporter

sudo systemctl enable grafana-server
sudo systemctl start grafana-server

# --- Verify services ---
echo "===== Services Status ====="
sudo systemctl status prometheus --no-pager
sudo systemctl status node_exporter --no-pager
sudo systemctl status grafana-server --no-pager

echo "===== Installation Completed ✅ ====="
echo "Prometheus : http://SERVER_IP:9090"
echo "Grafana    : http://SERVER_IP:3000"
echo "Node Exp.  : http://SERVER_IP:9100/metrics"