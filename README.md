# ☁️ Azure Infrastructure as Code | Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white"/>
  <img src="https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white"/>
  <img src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black"/>
  <img src="https://img.shields.io/badge/Automation-GitHub-181717?style=for-the-badge&logo=github&logoColor=white"/>
</p>

<p align="center">
  **Building scalable, reusable and production-oriented Azure infrastructure with Terraform.**
</p>

---

## 🚀 Project Overview

This repository demonstrates end-to-end Azure infrastructure deployment using reusable Terraform modules hosted on GitHub.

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

**01 — Authenticate**
```bash
az login
```

**02 — Initialize**
```bash
terraform init
```

**03 — Validate**
```bash
terraform validate
```

**04 — Format**
```bash
terraform fmt -recursive
```

**05 — Plan**
```bash
terraform plan
```

**06 — Apply**
```bash
terraform apply
```

**07 — Destroy**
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
  **⚡ Automate. Standardize. Scale.**
  <br/>
  <sub>Azure Infrastructure | Terraform | DevOps Engineering</sub>
</p>