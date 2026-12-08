---

### 2. `configs/network_ip_plan.md`

```markdown
# Small-Office LAN & IP Addressing Plan

## 1. Core Network Parameters
- **Network Subnet:** `192.168.10.0/24`
- **Subnet Mask:** `255.255.255.0`
- **Default Gateway (Router):** `192.168.10.1`
- **Primary / Secondary DNS:** `8.8.8.8` / `1.1.1.1`
- **DHCP Dynamic Pool:** `192.168.10.100` – `192.168.10.200` (24-hour lease)
- **Static IP Reservation Range:** `192.168.10.2` – `192.168.10.99`

---

## 2. Static IP Assignment Table

| Device Name | Role / Type | Interface | Static IP Address | Switch Port | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `GW-RTR-01` | Core Router / Firewall | LAN1 | `192.168.10.1` | Port 1 (Uplink) | NAT, DHCP Server & DNS Forwarder |
| `SW-CORE-01` | 24-Port Managed Switch | Mgmt VLAN | `192.168.10.2` | — | Connects all wired endpoints |
| `SRV-UBUNTU-01` | File & Intranet Server | eth0 | `192.168.10.10` | Port 2 | Runs Nginx (HTTP) & Samba (SMB) |
| `NAS-BKP-01` | Backup Storage Node | eth0 | `192.168.10.20` | Port 3 | Stores nightly server snapshots |
| `PRN-HP-01` | Shared Office Printer | eth0 | `192.168.10.50` | Port 4 | Static IP prevents driver disconnects |
| `AP-WIFI-01` | Wireless Access Point | eth0 | `192.168.10.60` | Port 5 | Serves laptops via DHCP pool `.100-.200` |

---

## 3. Router & Switch Configuration Checklist
1. Change default admin credentials on `GW-RTR-01` and `SW-CORE-01`.
2. Configure LAN interface to `192.168.10.1/24` and enable DHCP for `.100` through `.200`.
3. Add static MAC-to-IP bindings for `SRV-UBUNTU-01` (`.10`) and `PRN-HP-01` (`.50`).
4. Verify end-to-end connectivity from a DHCP client using `ping 192.168.10.1`, `ping 192.168.10.10`, and `nslookup google.com`.