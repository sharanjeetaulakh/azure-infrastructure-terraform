
# ☁️ NextOps – Azure Infrastructure as Code (Terraform)

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Infrastructure-Automation-success?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Environment-Dev-orange?style=for-the-badge" />
</p>

<p align="center">
  <b>Automating Azure Cloud Infrastructure using Terraform Modules</b>
</p>

---

## 📌 Project Overview

NextOps Infrastructure as Code is a Terraform-based project designed to automate the deployment of Azure cloud infrastructure.

Instead of manually creating Azure resources through the Azure Portal, this project uses reusable Terraform modules to provision and manage infrastructure in a structured and consistent way.

The project follows a modular approach, making infrastructure easier to maintain, scale, reuse, and manage across different environments.

## 🎯 Project Objectives

- Automate Azure infrastructure provisioning.
- Use reusable Terraform modules.
- Follow Infrastructure as Code (IaC) practices.
- Reduce manual configuration and human errors.
- Maintain organized environment-specific configurations.
- Create a scalable and maintainable cloud infrastructure.

---

## 🏗️ Azure Infrastructure Architecture

The project provisions the following Azure resources:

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
        NSG Association     Public IP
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

## 📂 Project Structure

```text
nextops-infrastructure-as-code/
│
├── environment/
│   │
│   └── dev/
│       ├── main.tf
│       ├── variable.tf
│       ├── dev.tfvars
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

Follow these steps to deploy the Azure infrastructure.

### Step 1: Clone the Repository

```powershell
git clone https://github.com/sharanjeetaulakh/nextops-infrastructure-as-code.git
```

### Step 2: Navigate to Development Environment

```powershell
cd nextops-infrastructure-as-code/environment/dev
```

### Step 3: Configure Variables

Open the `dev.tfvars` file and configure your Azure infrastructure values.

Example:

```hcl
rgs = {
  dev = {
    name     = "rg-nextops-dev-001"
    location = "centralindia"
  }
}
```

Configure your VNet, subnets, NSGs, public IPs, NAT Gateway, NICs and Linux VM settings according to your environment.

**Important:** Never commit passwords, credentials, or other sensitive information to GitHub.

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

### Step 9: Verify Deployment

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

If you want to remove the infrastructure created by Terraform, execute:

```powershell
terraform destroy -var-file="dev.tfvars"
```

Type `yes` after reviewing the destruction plan.

**Warning:** This command deletes resources managed by the Terraform configuration. Use it carefully.

---

## 🔒 Security Best Practices

- Keep sensitive credentials out of GitHub.
- Use Terraform sensitive variables for passwords.
- Never commit `.tfstate` files.
- Use `.gitignore` to exclude local Terraform files.
- Prefer Azure Key Vault for secret management.
- Use least-privilege access for Azure authentication.
- Use remote state storage with proper access controls.

---

## 📈 Key Learning Outcomes

Through this project, the following concepts are implemented:

- Infrastructure as Code (IaC).
- Terraform module integration.
- Azure networking architecture.
- Resource dependencies using `depends_on`.
- Terraform input variables and `.tfvars` files.
- Terraform data sources.
- Linux VM provisioning.
- Automated cloud infrastructure deployment.
- Git and GitHub repository management.

---

## 👩‍💻 Author

**NextOps Infrastructure as Code Project**

GitHub: [sharanjeetaulakh](https://github.com/sharanjeetaulakh)

---

<p align="center">
  <b>☁️ Automate Infrastructure. Simplify Cloud. Scale with Confidence.</b>
</p>
