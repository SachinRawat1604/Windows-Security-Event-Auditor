# Small-Office-Network-Server-Lab

An end-to-end **IT Infrastructure & System Administration** lab simulating the deployment of a 15-user small-office network, local Linux file/web server, IP addressing scheme (DHCP + Static IPs), firewall rules, and disaster recovery verification.

---

## 🎯 Job Skills Demonstrated

- **Network Architecture & Devices:** Router gateway configuration, L2 switch port allocation, LAN subnetting (`192.168.10.0/24`), DHCP scope management, and DNS forwarding.
- **Server Installation & Maintenance:** Automated provisioning of an Ubuntu Linux server running **Nginx** (internal intranet portal) and **Samba** (shared department drive).
- **Security & Access Control:** Host-based firewall configuration (`ufw`), role-based shared folder permissions, and static IP reservations for critical infrastructure.
- **Disaster Recovery & Documentation:** Documented IP allocation tables, network topology diagrams, and verified backup restoration drills.

---

## 🌐 Office Network Topology

```text
                         [ ISP / WAN ]
                               |
                    +---------------------+
                    |   Office Router     |
                    |  IP: 192.168.10.1   |
                    |  DHCP: .100 - .200  |
                    |  DNS: 8.8.8.8 / 1.1 |
                    +----------+----------+
                               |
                    +----------+----------+
                    | 24-Port L2 Switch   |
                    +--+-------+-------+--+
                       |       |       |
          +------------+       |       +------------+
          |                    |                    |
+---------v---------+ +--------v--------+ +---------v---------+
| Ubuntu File/Web   | | Network Printer | | Employee Laptops  |
| Server (Static)   | | (Static IP)     | | (DHCP Clients)    |
| 192.168.10.10     | | 192.168.10.50   | | 192.168.10.100+   |
+-------------------+ +-----------------+ +-------------------+