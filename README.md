# Enterprise Network Infrastructure — TechSolutions SARL

> Academic project — Group 3A51 | Systems & Networks Module

## Overview

Design, deployment and validation of a complete enterprise network
infrastructure for the fictional company TechSolutions SARL.
Full-mesh backbone, inter-department IPsec VPN tunnels, real-time monitoring.

## Architecture

- Backbone : full-mesh topology (6 routers)
- Routing protocol : OSPF (single area 0)
- Security : IPsec/GRE encrypted tunnels between all departments
- NAT overload on each department router

## Departments & Addressing

| Department      | Subnet        | Gateway    | Services                           |
| --------------- | ------------- | ---------- | ---------------------------------- |
| Web/Marketing   | 10.10.0.0/19  | 10.10.0.1  | Apache2, DHCP, NAT                 |
| Supervision IT1 | 10.10.32.0/21 | 10.10.32.1 | Prometheus, Grafana, Node Exporter |
| Supervision IT2 | 10.10.40.0/21 | 10.10.40.1 | Node Exporter                      |
| Collaboration   | 10.10.50.0/24 | 10.10.50.1 | NFS Server                         |
| Database        | 10.10.48.0/23 | 10.10.48.1 | MariaDB, role-based access         |

## Backbone Addressing

| Router     | Router-ID | WAN IP       |
| ---------- | --------- | ------------ |
| R-Internet | 1.1.1.1   | 203.0.113.1  |
| R-Web      | 2.2.2.2   | 203.0.112.10 |
| R-IT1      | 3.3.3.3   | 203.0.112.14 |
| R-IT2      | 4.4.4.4   | 203.0.112.18 |
| R-BD       | 5.5.5.5   | 203.0.112.2  |
| R-NFS      | 6.6.6.6   | 203.0.112.6  |

## Tech Stack

| Category     | Technologies                       |
| ------------ | ---------------------------------- |
| Simulation   | GNS3, VMware Workstation           |
| Networking   | Cisco IOS, OSPF, IPsec, GRE, NAT   |
| OS           | Ubuntu Server 22.04                |
| Web          | Apache2                            |
| Database     | MariaDB                            |
| File Sharing | NFS (Network File System)          |
| Monitoring   | Prometheus, Grafana, Node Exporter |
| Scripting    | Bash Shell                         |

## Repository Structure

configs/backbone/ → 6 backbone router configurations
configs/departments/ → 5 department router configurations
scripts/ → shell automation scripts
docs/ → PDF documentation + diagrams
screenshots/ → validation captures

## Team

| Name         | Department        |
| ------------ | ----------------- |
| klidi sirine | Web / Marketing   |
| etudiant 1   | Supervision IT1   |
| etudiant 2   | Database          |
| etudiant 3   | Supervision IT2   |
| etudiant 4   | Collaboration/NFS |
