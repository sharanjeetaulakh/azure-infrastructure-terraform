# ☁️ Azure Infrastructure as Code | Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white"/>
  <img src="https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white"/>
  <img src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black"/>
  <img src="https://img.shields.io/badge/Automation-GitHub-181717?style=for-the-badge&logo=github&logoColor=white"/>
</p>

<p align="center">
  <b>Building scalable, reusable and production-oriented Azure infrastructure with Terraform.</b>
</p>

---

## 🚀 Project Overview

This repository demonstrates an end-to-end Azure infrastructure deployment using reusable Terraform modules hosted on GitHub.

Each Azure resource is managed independently through modular configurations, making infrastructure easier to maintain, reuse and scale across multiple environments.

## 🏗️ Infrastructure Architecture

```text
                 AZURE CLOUD
                      │
               Resource Group
                      │
              Virtual Network
                      │
                   Subnet
                      │
           ┌──────────┴──────────┐
           │                     │
          NSG                 NAT Gateway
           │                     │
     NSG Association       NAT Association
           │                     │
           └──────────┬──────────┘
                      │
                  Public IP
                      │
               Network Interface
                      │
                Linux VM
```

## 📦 Terraform Modules

| # | Azure Resource | Module |
|---|---|---|
| 01 | Resource Group | [terraform-azure-resource-group](https://github.com/sharanjeetaulakh/terraform-azure-resource-group) |
| 02 | Virtual Network | [terraform-azure-vnet](https://github.com/sharanjeetaulakh/terraform-azure-vnet) |
| 03 | Subnet | [terraform-azure-subnet](https://github.com/sharanjeetaulakh/terraform-azure-subnet) |
| 04 | Network Security Group | [terraform-azure-nsg](https://github.com/sharanjeetaulakh/terraform-azure-nsg) |
| 05 | NSG Association | [terraform-azure-nsg-association](https://github.com/sharanjeetaulakh/terraform-azure-nsg-association) |
| 06 | Public IP | [terraform-azure-public-ip](https://github.com/sharanjeetaulakh/terraform-azure-public-ip) |
| 07 | NAT Gateway | [terraform-azure-nat-gateway](https://github.com/sharanjeetaulakh/terraform-azure-nat-gateway) |
| 08 | NAT Associations | [terraform-azure-nat-associations](https://github.com/sharanjeetaulakh/terraform-azure-nat-associations) |
| 09 | Network Interface | [terraform-azure-nic](https://github.com/sharanjeetaulakh/terraform-azure-nic) |
| 10 | Linux Virtual Machine | [terraform-azure-linux-vm](https://github.com/sharanjeetaulakh/terraform-azure-linux-vm) |

## ⚙️ Key Features

- ♻️ Reusable GitHub Terraform modules
- 🔄 Dynamic resource provisioning using `for_each`
- 🌍 Environment-specific configurations
- 🧩 Modular infrastructure design
- 🔐 Network security configuration
- 📡 Public IP and NAT Gateway integration
- 🖥️ Linux Virtual Machine provisioning
- 📈 Scalable and maintainable architecture

## 📁 Project Structure

```text
terraform-azure-infrastructure/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
│
└── environments/
    ├── dev/
    └── qa/
```

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud Infrastructure |
| Terraform | Infrastructure as Code |
| Azure CLI | Authentication & Management |
| GitHub | Module Source Control |
| Linux | Virtual Machine Operating System |

## 🚀 Deployment Workflow

**Step 1 — Authenticate**
```bash
az login
```

**Step 2 — Initialize**
```bash
terraform init
```

**Step 3 — Validate**
```bash
terraform validate
```

**Step 4 — Format**
```bash
terraform fmt -recursive
```

**Step 5 — Plan**
```bash
terraform plan
```

**Step 6 — Apply**
```bash
terraform apply
```

**Step 7 — Destroy**
```bash
terraform destroy
```

## 🌐 Environment Strategy

The same reusable infrastructure modules can be configured for:

- `dev` – Development
- `qa` – Quality Assurance
- `test` – Testing
- `prod` – Production

Resource configurations can be adjusted independently through environment-specific variable files.

---

<p align="center">
  <b>⚡ Automate. Standardize. Scale.</b>
  <br/>
  <sub>Azure Infrastructure | Terraform | DevOps Engineering</sub>
</p>