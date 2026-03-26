#!/bin/bash
# ============================================
# nfs_server_setup.sh
# NFS Server — Automated Deployment
# Department: Collaboration
# TechSolutions SARL — Group 3A51
# ============================================

echo "===== NFS Server Setup ====="

# --- Update system ---
sudo apt update -y
sudo apt upgrade -y

# --- Install NFS Kernel Server ---
sudo apt install -y nfs-kernel-server

# --- Verify installation ---
echo "===== Verifying NFS installation ====="
dpkg -l | grep nfs-kernel-server

# ============================================
# DIRECTORY SETUP
# ============================================

# --- Create shared directory ---
sudo mkdir -p /export/collaboration

# --- Set permissions ---
sudo chown nobody:nogroup /export/collaboration
sudo chmod 777 /export/collaboration

# --- Verify directory ---
echo "===== Shared directory ====="
ls -ld /export/collaboration

# ============================================
# NFS EXPORTS CONFIGURATION
# ============================================

# --- Backup original exports file ---
sudo cp /etc/exports /etc/exports.bak

# --- Add export rules for each department ---
# Web/Marketing department
grep -qxF '/export/collaboration 10.10.0.0/19(rw,sync,no_subtree_check)' /etc/exports || \
echo '/export/collaboration 10.10.0.0/19(rw,sync,no_subtree_check)' | sudo tee -a /etc/exports

# Supervision IT1 department
grep -qxF '/export/collaboration 10.10.32.0/21(rw,sync,no_subtree_check)' /etc/exports || \
echo '/export/collaboration 10.10.32.0/21(rw,sync,no_subtree_check)' | sudo tee -a /etc/exports

# Supervision IT2 department
grep -qxF '/export/collaboration 10.10.40.0/21(rw,sync,no_subtree_check)' /etc/exports || \
echo '/export/collaboration 10.10.40.0/21(rw,sync,no_subtree_check)' | sudo tee -a /etc/exports

# Database department
grep -qxF '/export/collaboration 10.10.48.0/23(rw,sync,no_subtree_check)' /etc/exports || \
echo '/export/collaboration 10.10.48.0/23(rw,sync,no_subtree_check)' | sudo tee -a /etc/exports

# --- Verify exports file ---
echo "===== NFS Exports Configuration ====="
cat /etc/exports

# ============================================
# ENABLE AND START NFS SERVICE
# ============================================

# --- Apply exports ---
sudo exportfs -a

# --- Restart NFS service ---
sudo systemctl enable nfs-kernel-server
sudo systemctl restart nfs-kernel-server

# --- Verify service ---
echo "===== NFS Service Status ====="
sudo systemctl status nfs-kernel-server --no-pager

# ============================================
# FINAL VERIFICATION
# ============================================

echo "===== Active Exports ====="
sudo exportfs -v

echo "===== Installation Completed ✅ ====="
echo "Shared directory : /export/collaboration"
echo "Allowed networks :"
echo "  - Web/Marketing  : 10.10.0.0/19"
echo "  - Supervision IT1: 10.10.32.0/21"
echo "  - Supervision IT2: 10.10.40.0/21"
echo "  - Database       : 10.10.48.0/23"
echo ""
echo "To mount from client:"
echo "  sudo mount SERVER_IP:/export/collaboration /mnt/collaboration"
```

