# Disaster Recovery & Backup Restoration Drill

**Test Date:** 2026-12-08  
**Target System:** `SRV-UBUNTU-01` (`192.168.10.10`)  
**Objective:** Verify that accidental deletion of shared department files can be recovered within the 30-minute Recovery Time Objective (RTO).

---

## 1. Incident Simulation
- **Scenario:** Critical operational files inside `/srv/office_share/` were accidentally deleted by a user (`rm -rf /srv/office_share/*`).
- **Impact:** Staff unable to access shared templates and SOP documents.

---

## 2. Recovery Procedure Executed

1. **Verify Latest Backup Archive:**
   ```bash
   ls -lh /var/backups/office_share/
   # Located: office_share_2026-12-08.tar.gz