# ☁️ Azure Infrastructure as Code – Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Infrastructure-Automation-success?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Reusable-Multi--Environment-orange?style=for-the-badge" />
</p>

<p align="center">
  <b>Automating Azure Cloud Infrastructure using Reusable Terraform Modules</b>
</p>

---

## 📌 Project Overview

Azure Infrastructure as Code is a reusable Terraform-based project designed to automate the provisioning and management of Microsoft Azure cloud infrastructure.

Instead of manually creating Azure resources through the Azure Portal, this project uses reusable Terraform modules hosted on GitHub to provision infrastructure in a structured, consistent, and scalable way.

The repository is designed to be project-independent. Developers and DevOps engineers can clone the repository, configure their environment-specific values, and deploy Azure infrastructure without rewriting the core Terraform configuration.

The same codebase can be reused across multiple projects and environments.

## 🎯 Project Objectives

- Automate Azure infrastructure provisioning.
- Integrate reusable Terraform modules from GitHub.
- Follow Infrastructure as Code (IaC) practices.
- Reduce manual configuration and human errors.
- Maintain environment-specific configurations.
- Implement modular and scalable infrastructure.
- Reuse the same Terraform code across different projects.
- Simplify infrastructure deployment and management.

---

## 📦 Terraform Modules

| **#** | **Azure Resource** | **GitHub Module** |
|---|---|---|
| 01 | Resource Group | [terraform-azure-resource-group](https://github.com/sharanjeetaulakh/terraform-azure-resource-group) |
| 02 | Virtual Network | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 03 | Subnet | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 04 | Network Security Group | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 05 | NSG Association | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 06 | Public IP | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 07 | NAT Gateway | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 08 | NAT Association | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 09 | Network Interface | [terraform-azure-networking](https://github.com/sharanjeetaulakh/terraform-azure-networking) |
| 10 | Linux Virtual Machine | [terraform-azure-linux-vm](https://github.com/sharanjeetaulakh/terraform-azure-linux-vm) |

---

## 🏗️ Azure Infrastructure Architecture

The repository provisions Azure resources using reusable Terraform modules.

| Resource | Description |
|---|---|
| Resource Group | Organizes Azure resources |
| Virtual Network | Provides private network connectivity |
| Subnets | Divides the virtual network |
| Network Security Groups | Controls inbound and outbound traffic |
| NSG Associations | Associates NSGs with subnets |
| Public IP | Provides public network connectivity |
| NAT Gateway | Provides outbound internet connectivity |
| NAT Associations | Connects NAT Gateway with IP and subnets |
| Network Interface | Connects virtual machines to networks |
| Linux Virtual Machine | Deploys Linux-based compute resources |

## 🔄 Infrastructure Deployment Flow

```text
             Terraform Configuration
                       |
                       |
                 Resource Group
                       |
                       |
                 Virtual Network
                       |
                       |
                    Subnets
                       |
             +---------+---------+
             |                   |
            NSG              NAT Gateway
             |                   |
       NSG Association      Public IP
             |                   |
             |             NAT Association
             |                   |
             +---------+---------+
                       |
               Network Interface
                       |
               Linux Virtual Machine
```

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| Microsoft Azure | Cloud Platform |
| AzureRM Provider | Azure resource management |
| Git | Version Control |
| GitHub | Source Code Management |
| Linux | Virtual Machine Operating System |
| PowerShell | Command-line execution |

---

## 📂 Repository Structure

```text
azure-infrastructure-terraform/
│
├── environment/
│   │
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   ├── dev.tfvars
│   │   ├── provider.tf
│   │   └── README.md
│   │
│   ├── qa/
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   ├── qa.tfvars
│   │   ├── provider.tf
│   │   └── README.md
│   │
│   └── prod/
│       ├── main.tf
│       ├── variable.tf
│       ├── prod.tfvars
│       ├── provider.tf
│       └── README.md
│
├── .gitignore
│
└── README.md
```

### File Description

| File | Purpose |
|---|---|
| main.tf | Defines Terraform modules and infrastructure |
| variable.tf | Declares input variables |
| dev.tfvars | Contains development environment values |
| qa.tfvars | Contains QA environment values |
| prod.tfvars | Contains production environment values |
| provider.tf | Configures AzureRM provider |
| .gitignore | Excludes Terraform files and sensitive data |
| README.md | Project documentation |

---

## ⚙️ Prerequisites

Before running this project, make sure you have:

- An active Microsoft Azure subscription.
- Terraform installed.
- Git installed.
- Azure CLI installed.
- Azure authentication configured.

### Required Tools

Check Terraform:

```powershell
terraform version
```

Check Azure CLI:

```powershell
az version
```

Check Git:

```powershell
git --version
```

---

## 🔐 Azure Authentication

Login to your Azure account:

```powershell
az login
```

Check the active subscription:

```powershell
az account show
```

If you have multiple subscriptions, select the required subscription:

```powershell
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

---

## 🚀 How to Deploy the Infrastructure

Follow these steps to deploy Azure infrastructure.

### Step 1: Clone the Repository

```powershell
git clone https://github.com/sharanjeetaulakh/azure-infrastructure-terraform.git
```

### Step 2: Navigate to the Required Environment

For Development:

```powershell
cd azure-infrastructure-terraform/environment/dev
```

For QA:

```powershell
cd ../qa
```

For Production:

```powershell
cd ../prod
```

### Step 3: Configure Environment Variables

Open the respective `.tfvars` file and configure your Azure infrastructure values.

Example:

```hcl
rgs = {
  dev = {
    name     = "rg-project-dev-001"
    location = "centralindia"
  }
}
```

Update the resource configurations according to your project requirements:

- Resource Groups
- Virtual Networks
- Subnets
- Network Security Groups
- Public IPs
- NAT Gateway
- Network Interfaces
- Linux Virtual Machines

**Important:** Keep the core Terraform configuration reusable. Change environment-specific values in the corresponding `.tfvars` file.

Never commit passwords, credentials, or other sensitive information to GitHub.

### Step 4: Initialize Terraform

```powershell
terraform init
```

This command initializes the Terraform working directory and downloads the required providers and modules.

### Step 5: Validate Configuration

```powershell
terraform validate
```

This checks the Terraform configuration for syntax and structural errors.

### Step 6: Format Terraform Files

```powershell
terraform fmt -recursive
```

This formats Terraform files according to standard Terraform formatting conventions.

### Step 7: Generate Execution Plan

```powershell
terraform plan -var-file="dev.tfvars"
```

Terraform displays the resources that will be created, updated, or destroyed.

### Step 8: Apply Infrastructure

```powershell
terraform apply -var-file="dev.tfvars"
```

Review the execution plan and type `yes` when prompted.

Terraform will start provisioning the Azure resources.

### Step 9: View Terraform Outputs

```powershell
terraform output
```

Use the outputs to retrieve deployed infrastructure details, such as resource names, network information, public IPs, and VM details, where exposed by the root module.

### Step 10: Verify Deployment

Login to Azure Portal and verify the created resources:

- Resource Group
- Virtual Network
- Subnets
- Network Security Groups
- Public IP
- NAT Gateway
- Network Interface
- Linux Virtual Machine

---

## 🧹 Destroy Infrastructure

To remove infrastructure managed by the current Terraform configuration, execute:

```powershell
terraform destroy -var-file="dev.tfvars"
```

Review the destruction plan and type `yes` when prompted.

**Warning:** This command deletes resources managed by the Terraform configuration. Use it carefully, especially in production environments.

---

## 🔒 Security Best Practices

- Keep sensitive credentials out of GitHub.
- Use Terraform sensitive variables for passwords.
- Never commit `.tfstate` files.
- Use `.gitignore` to exclude local Terraform files.
- Prefer Azure Key Vault for secret management.
- Use least-privilege access for Azure authentication.
- Use remote state storage with proper access controls.
- Avoid hardcoding environment-specific configurations.

---

## 📈 Key Implementation Areas

- Infrastructure as Code (IaC).
- Reusable Terraform GitHub modules.
- Azure networking architecture.
- Resource dependencies using `depends_on`.
- Terraform input variables and `.tfvars` files.
- Terraform data sources.
- Linux VM provisioning.
- Environment-based infrastructure management.
- Automated cloud infrastructure deployment.
- Git and GitHub repository management.

---

## 👩‍💻 Author

**Sharanjeet Kaur**

DevOps Engineer | Azure | Terraform | Azure DevOps | CI/CD

GitHub: [@sharanjeetaulakh](https://github.com/sharanjeetaulakh)

---

<p align="center">
 ---

## ⭐ Support This Project

If you find this project useful, please give it a ⭐ and support its development.

Your support is appreciated!


</p>
