# Windows-Security-Event-Auditor

A native **Windows PowerShell Endpoint Security & Event Log Auditing** tool built for IT Support, Desktop Engineering, and Junior System Administrator workflows. It inspects workstation firewall state, antivirus health, privileged local accounts, and critical Windows Event Logs, exporting results to a timestamped CSV audit report.

---

## 🎯 Skills Demonstrated

- **Endpoint Security Hardening:** Verifying Domain, Private, and Public Windows Firewall profiles (`Get-NetFirewallProfile`) and Windows Defender real-time protection (`Get-MpComputerStatus`).
- **Identity & Access Auditing:** Enumerating privileged members of the local `Administrators` group (`Get-LocalGroupMember`) to detect unauthorized privilege escalation.
- **Windows Event Log Triage:** Querying `System` Critical and Error events (`Get-WinEvent`) for rapid root-cause troubleshooting.
- **Compliance Reporting:** Exporting structured audit findings into timestamped `.csv` reports for IT security reviews.

---

## 📸 Live Execution Output

![Windows Security & Event Auditor Output](assets/audit_demo.png)

## 🚀 How to Run Locally (Windows PowerShell)

1. Open **Windows PowerShell** (no WSL or third-party software required).
2. Navigate to the project folder and run the audit script:
   ```powershell
   cd "$env:USERPROFILE\OneDrive\Desktop\Windows-Security-Event-Auditor"
   powershell -ExecutionPolicy Bypass -File .\audit_workstation.ps1