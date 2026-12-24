☁️ Azure Infrastructure Automation using Terraform

<p align="center">
<img src="https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white"/>
<img src="https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white"/>
<img src="https://img.shields.io/badge/OS-Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white"/>
<img src="https://img.shields.io/badge/Environment-Dev-success?style=for-the-badge"/>
</p>

<p align="center">
<b>Automating Azure Cloud Infrastructure with Terraform & Reusable Modules</b>
</p>

🚀 Project Overview

This project focuses on automating the provisioning of Microsoft Azure infrastructure using Terraform (Infrastructure as Code).

It uses reusable Terraform modules to deploy a complete Azure networking and compute environment, reducing manual configuration and making infrastructure deployment consistent, scalable, and repeatable.

The infrastructure is designed with a modular architecture and follows DevOps best practices.

🏗️ Architecture Overview
text
                 AZURE CLOUD
                      |
              Resource Group
                      |
              Virtual Network
                      |
          +-----------+-----------+
          |           |           |
       Web Subnet  App Subnet  DB Subnet
          |           |           |
         NSG         NSG        Security
          |           |           |
          +-----------+-----------+
                      |
                 NAT Gateway
                      |
                  Public IP
                      |
              Network Interface
                      |
                Linux VM
                Ubuntu 22.04

🛠️ Azure Resources Provisioned
Resource	Description
Resource Group	Azure resource organization
Virtual Network	Private network environment
Subnets	Network segmentation
NSG	Network traffic security
NSG Association	Security group attachment
Public IP	Public network addressing
NAT Gateway	Outbound internet connectivity
NAT Associations	NAT subnet and IP attachment
NIC	Virtual machine networking
Linux VM	Ubuntu-based virtual machine
💻 Tech Stack
Technology	Purpose
Microsoft Azure	Cloud Platform
Terraform	Infrastructure as Code
HCL	Configuration Language
Git & GitHub	Version Control
Azure CLI	Cloud Authentication
Ubuntu 22.04	Linux Operating System
📂 Repository Structure
text
environment/
└── dev/
    ├── main.tf
    ├── variable.tf
    ├── dev.tfvars
    ├── provider.tf
    ├── output.tf
    └── README.md

⚙️ Deployment Guide
1️⃣ Prerequisites

Install the following tools:

Terraform
Azure CLI
Git
Active Azure Subscription
2️⃣ Clone Repository
bash
git clone <YOUR_REPOSITORY_URL>
cd environment/dev

3️⃣ Authenticate with Azure
bash
az login


Verify subscription:

bash
az account show

4️⃣ Configure Variables

Update dev.tfvars with your Azure resource configuration.

Configure resource names, locations, networking details, VM specifications, and credentials.

Never commit passwords or sensitive information to GitHub.

5️⃣ Initialize Terraform
bash
terraform init


Downloads the required providers and reusable modules.

6️⃣ Validate Configuration
bash
terraform validate


Checks Terraform configuration for errors.

7️⃣ Format Code
bash
terraform fmt -recursive

8️⃣ Review Infrastructure Plan
bash
terraform plan -var-file="dev.tfvars"


Reviews the resources Terraform intends to create.

9️⃣ Deploy Infrastructure
bash
terraform apply -var-file="dev.tfvars"


Type yes to confirm deployment.

🔟 Destroy Infrastructure
bash
terraform destroy -var-file="dev.tfvars"


Removes the infrastructure managed by Terraform after confirmation.

⚠️ Warning: This operation permanently deletes managed resources.

🔐 Security Best Practices
Keep credentials outside version control.
Use sensitive Terraform variables.
Never upload .tfstate files.
Use Azure RBAC for access management.
Follow the principle of least privilege.
Store production secrets in Azure Key Vault.
🎯 Key Learning Outcomes

Through this project, I worked with:

Infrastructure as Code (IaC).
Modular Terraform architecture.
Azure networking and subnet segmentation.
NSG configuration and associations.
NAT Gateway and Public IP integration.
Azure NIC and Linux VM provisioning.
Terraform variables and reusable modules.
Infrastructure lifecycle management.
🌟 Project Highlights
Modular and reusable Terraform configuration.
Automated Azure resource provisioning.
Centralized variable management.
Repeatable development environment deployment.
Networking and compute infrastructure integration.
👨‍💻 Author

DevOps | Cloud | Infrastructure Automation

Built with ❤️ using Terraform and Microsoft Azure.

<p align="center">
<b>Automate Everything. Deploy Consistently. Scale Confidently. 🚀</b>
</p>
