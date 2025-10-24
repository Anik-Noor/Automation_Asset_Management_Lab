# Automation_Asset_Management_Lab
This lab demonstrates automation in IT environments using **Python**, **Ansible**, and **PowerShell** for:
- Asset discovery and inventory management  
- Configuration automation  
- Microsoft 365 administration  
- System health monitoring  

![Automation Banner](screenshots/lab_banner.png)

## 🔧 Overview

| Category | Description |
|-----------|--------------|
| **Lab Name** | Automation & Asset Management |
| **Languages** | Python, YAML, PowerShell |
| **Environment** | Windows Server 2022, Ubuntu 22.04, Microsoft 365 Admin |
| **Focus Areas** | Automation, Asset Discovery, Configuration, Monitoring |

## ⚙️ 1. Automated Asset Discovery (Python)

**Script:** `python_scripts/asset_discovery.py`

This Python script automatically discovers system assets and exports details into a CSV file.

### 🧠 Run Command
```bash
python asset_discovery.py
```

The generated file will appear as:
```
results/asset_inventory.csv
```

## 🪄 2. Configuration Management (Ansible)

**Playbook:** `ansible_playbooks/deploy_nginx.yml`

Automates installation and configuration of Nginx web servers.

### 🧩 Run Command
```bash
ansible-playbook deploy_nginx.yml -i inventory.ini
```

## 💻 3. Microsoft 365 Administration (PowerShell)

**Script:** `powershell_scripts/M365_License_Report.ps1`

Automates user license report generation from Microsoft 365.

### 🧩 Run Command
```powershell
.\M365_License_Report.ps1
```

## 📈 4. System Health Monitoring (PowerShell)

**Script:** `powershell_scripts/System_Health_Check.ps1`

Collects CPU and memory metrics and can be extended for alerting.

### 🧩 Run Command
```powershell
.\System_Health_Check.ps1
```

## 👤 Author
**Noor Hossain Anik**  
Westmead, NSW  
📧 [noorhanik@outlook.com](mailto:noorhanik@outlook.com)  
🔗 [linkedin.com/in/noor-hossain-anik](https://linkedin.com/in/noor-hossain-anik)
