# Azure Infrastructure Deployment Using Terraform Modules

<p align="center">
  <strong>Modular Infrastructure as Code | Azure | Terraform | GitHub</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Environment-Development-2EA44F" />
  <img src="https://img.shields.io/badge/Architecture-Modular-orange" />
</p>

---

## Overview

This project automates the deployment of Azure networking infrastructure using **reusable Terraform modules hosted in GitHub repositories**.

It follows a modular Infrastructure as Code (IaC) approach, allowing Azure resources to be provisioned, managed, and maintained through centralized configuration and reusable components.

The implementation focuses on a Development environment with scalable networking components and clearly defined resource dependencies.

## Architecture

The deployment provisions the following Azure infrastructure components:

- Azure Resource Group
- Virtual Network (VNet)
- Subnets
- Network Security Groups (NSGs)
- NSG–Subnet Associations
- Public IP Address
- NAT Gateway
- NAT Gateway–Public IP Association
- NAT Gateway–Subnet Association
- Network Interface (NIC)

## Infrastructure Architecture

```text
                  Azure Subscription
                         |
                         v
                  Resource Group
                         |
                         v
                  Virtual Network
                         |
                         v
                      Subnets
                         |
             +-----------+-----------+
             |                       |
             v                       v
            NSG                  NAT Gateway
             |                       |
             v                       v
       NSG Association          Public IP
                                     |
                                     v
                           NAT Gateway Public IP
                               Association
                                     |
                                     v
                           NAT Gateway Subnet
                               Association

                    Subnet + Public IP
                           |
                           v
                  Network Interface
```

## Project Structure

```text
dev/
├── main.tf
├── data.tf
├── variables.tf
├── providers.tf
├── dev.tfvars
└── README.md
```

| File | Responsibility |
|---|---|
| `main.tf` | Reusable module declarations |
| `data.tf` | Azure resource data lookups |
| `variables.tf` | Input variable definitions |
| `providers.tf` | Terraform and AzureRM provider configuration |
| `dev.tfvars` | Development environment values |
| `README.md` | Project documentation |

## Reusable Terraform Modules

The project consumes modules from GitHub repositories.

| Module | Responsibility |
|---|---|
| Resource Group | Creates Azure Resource Groups |
| VNet | Provisions Virtual Networks |
| Subnet | Creates VNet Subnets |
| NSG | Creates Network Security Groups |
| NSG Association | Associates NSGs with Subnets |
| Public IP | Provisions Public IP Addresses |
| NAT Gateway | Creates NAT Gateway resources |
| NAT Association | Connects NAT Gateways with Public IPs and Subnets |
| NIC | Creates Network Interfaces |

### GitHub Module Sources

**Resource Group Module**

```hcl
git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git
```

**Azure Networking Modules**

```hcl
git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/<module-folder>
```

Each networking module is maintained independently within the shared repository and referenced through its respective module directory.

## Environment Configuration

Development-specific configurations are maintained in `dev.tfvars`.

Example:

```hcl
rgs = {
  dev = {
    name     = "rg-nextops-dev-001"
    location = "Central India"
  }
}
```

The configuration supports centralized management of