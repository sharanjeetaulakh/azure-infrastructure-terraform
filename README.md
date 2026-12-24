☁️ Azure Infrastructure Automation
Infrastructure as Code | Terraform | Microsoft Azure

<p align="center">
<img src="https://img.shields.io/badge/AZURE-Cloud%20Infrastructure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white"/>
<img src="https://img.shields.io/badge/TERRAFORM-Infrastructure%20as%20Code-7B42BC?style=for-the-badge&logo=terraform&logoColor=white"/>
<img src="https://img.shields.io/badge/UBUNTU-22.04-E95420?style=for-the-badge&logo=ubuntu&logoColor=white"/>
<img src="https://img.shields.io/badge/ENVIRONMENT-DEVELOPMENT-success?style=for-the-badge"/>
</p>

<p align="center">
<b>🚀 Automating Cloud Infrastructure | Building Scalable Azure Environments</b>
</p>

🌐 About The Project

Welcome to my Azure Infrastructure Automation Project!

This repository demonstrates how to provision and manage Azure cloud infrastructure using Terraform and reusable modules.

The goal is to automate the deployment of networking and compute resources while following Infrastructure as Code (IaC) principles.

Instead of manually creating resources through Azure Portal, this project uses Terraform to deploy infrastructure in a consistent, repeatable, and maintainable way.

🏗️ Infrastructure Architecture

<p align="center">
<img src="https://img.shields.io/badge/Architecture-Azure%20Cloud-blue?style=for-the-badge"/>
</p>

text
                   ☁️ MICROSOFT AZURE
                           |
                    📦 Resource Group
                           |
                    🌐 Virtual Network
                           |
             +-------------+-------------+
             |             |             |
          Web Subnet    App Subnet    DB Subnet
             |             |             |
            NSG           NSG         Security
             |             |             |
             +-------------+-------------+
                           |
                     NAT Gateway
                           |
                       Public IP
                           |
                    Network Interface
                           |
                     🖥️ Linux VM
                       Ubuntu 22.04

⚡ Infrastructure Components
Azure Resource	Purpose
📦 Resource Group	Organizes Azure resources
🌐 Virtual Network	Private network infrastructure
🔹 Subnets	Network segmentation
🛡️ NSG	Network traffic security
🔗 NSG Association	Connects NSG with subnet
🌍 Public IP	Public IP connectivity
🚦 NAT Gateway	Outbound internet connectivity
🔌 NIC	Virtual machine networking
🖥️ Linux VM	Ubuntu virtual machine
🧰 Technology Stack

<p align="center">
<img src="https://skillicons.dev/icons?i=azure,terraform,linux,bash,git,github,vscode"/>
</p>

Technology	Usage
Microsoft Azure	Cloud infrastructure
Terraform	Infrastructure automation
HCL	Infrastructure configuration
Azure CLI	Azure authentication
Git & GitHub	Version control
Ubuntu	Linux operating system
📁 Project Structure
text
📦 nextops-infrastructure-as-code
 ┣ 📂 environment
 ┃ ┗ 📂 dev
 ┃   ┣ 📜 main.tf
 ┃   ┣ 📜 variable.tf
 ┃   ┣ 📜 provider.tf
 ┃   ┣ 📜 dev.tfvars
 ┃   ┗ 📜 output.tf
 ┣ 📜 .gitignore
 ┗ 📜 README.md

🚀 Deployment Workflow

Follow these steps to deploy the infrastructure.

Step 01 — Clone Repository
bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd environment/dev

Step 02 — Azure Authentication
bash
az login

Step 03 — Configure Variables

Update dev.tfvars with your resource names, network configuration, VM specifications and other required values.

Step 04 — Initialize Terraform
bash
terraform init

Step 05 — Validate Configuration
bash
terraform validate

Step 06 — Format Terraform Code
bash
terraform fmt -recursive

Step 07 — Review Deployment Plan
bash
terraform plan -var-file="dev.tfvars"

Step 08 — Deploy Azure Infrastructure
bash
terraform apply -var-file="dev.tfvars"


Type yes to confirm.

Step 09 — Verify Resources
bash
az resource list --output table

Step 10 — Destroy Infrastructure
bash
terraform destroy -var-file="dev.tfvars"


⚠️ This command deletes the Terraform-managed infrastructure after confirmation.

🔐 Security Practices
Sensitive credentials are not committed to GitHub.
Terraform state files are excluded from version control.
Azure access should follow least-privilege principles.
Production secrets should be stored securely using Azure Key Vault.
Use secure authentication instead of hardcoded credentials.
🎓 What I Learned
Designing modular Terraform configurations.
Automating Azure resource provisioning.
Implementing Azure Virtual Network architecture.
Configuring subnet-level NSG associations.
Integrating NAT Gateway and Public IP.
Deploying Linux Virtual Machines.
Managing infrastructure through Terraform lifecycle commands.
💡 Project Goals

✔ Automate Azure infrastructure deployment.

✔ Build reusable Terraform modules.

✔ Understand Azure networking architecture.

✔ Reduce manual cloud configuration.

✔ Follow Infrastructure as Code best practices.

👨‍💻 Connect & Explore

Project Domain: Cloud & DevOps Engineering

Cloud Platform: Microsoft Azure

Automation Tool: Terraform

Environment: Development

<p align="center">
<b>☁️ AUTOMATE • DEPLOY • MANAGE • SCALE 🚀</b>
</p>

<p align="center">
<i>Building infrastructure through code, one deployment at a time.</i>
</p>
