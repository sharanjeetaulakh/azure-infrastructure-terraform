# ☁️ Azure Infrastructure Automation | Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white"/>
  <img src="https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white"/>
  <img src="https://img.shields.io/badge/OS-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black"/>
  <img src="https://img.shields.io/badge/Automation-DevOps-2496ED?style=for-the-badge&logo=docker&logoColor=white"/>
</p>

<p align="center">
  <b>Automating Azure Infrastructure with Reusable Terraform Modules</b>
  <br/>
  <sub>Modular Architecture • Infrastructure as Code • Environment-Based Deployment</sub>
</p>

---

## 🚀 Project Overview

This project automates the provisioning of Azure infrastructure using reusable Terraform modules hosted in GitHub repositories.

The infrastructure follows a modular architecture where each Azure resource is managed independently and integrated through a centralized Terraform configuration.

The same infrastructure code can be reused across Development, QA, Testing and Production environments with environment-specific configurations.

## 🏗️ Infrastructure Architecture

```text
                   MICROSOFT AZURE
                          │
                    Resource Group
                          │
                   Virtual Network
                          │
                        Subnet
                          │
             ┌────────────┴────────────┐
             │                         │
      Network Security Group      NAT Gateway
             │                         │
       NSG Association           Public IP
             │                         │
             │                  NAT Association
             │                         │
             └────────────┬────────────┘
                          │
                   Network Interface
                          │
                    Linux Virtual
                       Machine
```

## ⚙️ Infrastructure Components

The project provisions the following Azure resources:

- Resource Group
- Virtual Network
- Subnet
- Network Security Group
- Network Security Group Association
- Public IP Address
- NAT Gateway
- NAT Gateway Association
- Network Interface (NIC)
- Linux Virtual Machine

## ✨ Key Features

- ♻️ Reusable GitHub Terraform modules
- 🔄 Dynamic resource provisioning using `for_each`
- 🌍 Environment-specific configurations
- 🧩 Modular and scalable architecture
- 🔐 Network Security Group integration
- 🌐 Public IP and NAT Gateway configuration
- 🖥️ Linux Virtual Machine deployment
- 📤 Terraform outputs for resource information
- 🔗 Git-based module source management
- 📈 Consistent and maintainable infrastructure

## 📁 Repository Structure

```text
terraform-azure-infrastructure/
│
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_vnet/
│   ├── azurerm_subnet/
│   ├── azurerm_nsg/
│   ├── azurerm_nsg_association/
│   ├── azurerm_public_ip/
│   ├── azurerm_nat_gateway/
│   ├── azurerm_nat_associations/
│   ├── azurerm_nic/
│   └── azurerm_VM/
│
├── environment/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── variables.tf
│   │   ├── terraform.tfvars
│   │   ├── outputs.tf
│   │   └── backend.tf
│   │
│   └── qa/
│       ├── main.tf
│       ├── provider.tf
│       ├── variables.tf
│       ├── terraform.tfvars
│       ├── outputs.tf
│       └── backend.tf
│
└── README.md
```

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud Infrastructure |
| Terraform | Infrastructure as Code |
| AzureRM Provider | Azure Resource Management |
| Azure CLI | Authentication |
| Git & GitHub | Version Control |
| Linux | Virtual Machine OS |

## 🔐 Prerequisites

Before deploying the infrastructure, ensure the following are installed:

- Azure Subscription
- Terraform CLI
- Azure CLI
- Git
- Appropriate Azure permissions

## 🚀 Deployment Guide

### 1. Azure Authentication