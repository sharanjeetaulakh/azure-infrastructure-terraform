Azure Infrastructure Deployment Using Terraform Modules
Overview

This project provisions Azure infrastructure using reusable Terraform modules hosted on GitHub.

<<<<<<< HEAD
The infrastructure is designed for a Development environment and follows a modular approach to create and manage Azure networking resources.
=======
The infrastructure is designed for a Development Environment and follows a modular approach to create and manage Azure networking resources.
>>>>>>> 1b3d6bd (Add Azure infrastructure README)

Architecture

The following Azure resources are provisioned:

Azure Resource Group
Azure Virtual Network (VNet)
Azure Subnets
Network Security Groups (NSGs)
NSG Subnet Associations
Azure Public IP
Azure NAT Gateway
NAT Gateway Public IP Association
NAT Gateway Subnet Associations
Azure Network Interface (NIC)
Project Structure
text
dev/
├── main.tf
├── data.tf
├── variables.tf
├── providers.tf
├── dev.tfvars
└── README.md

Terraform Modules

This project uses the following reusable GitHub modules:

Module	Purpose
Resource Group	Creates Azure Resource Groups
VNet	Creates Virtual Networks
Subnet	Creates Subnets
NSG	Creates Network Security Groups
NSG Association	Associates NSGs with Subnets
Public IP	Creates Public IP Addresses
NAT Gateway	Creates NAT Gateways
NAT Association	Associates NAT Gateway with Public IP and Subnets
NIC	Creates Network Interfaces
GitHub Module Sources
<<<<<<< HEAD

Resource Group

hcl
git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git


Azure Networking

=======
Resource Group
hcl
git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git

Azure Networking
>>>>>>> 1b3d6bd (Add Azure infrastructure README)
hcl
git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git

Prerequisites

Before deploying the infrastructure, ensure the following tools are installed:

Terraform
Azure CLI
Azure Subscription
Git
Azure Authentication

Login to Azure:

bash
az login


Check the active subscription:

bash
az account show


Set the required subscription:

bash
az account set --subscription "YOUR_SUBSCRIPTION_ID"

Configuration

The project uses dev.tfvars to manage development environment-specific values.

Example:

hcl
rgs = {
  dev = {
    name     = "rg-nextops-dev-001"
    location = "Central India"
  }
}


The configuration file contains values for:

Resource Groups
Virtual Networks
Subnets
Network Security Groups
Public IP Addresses
NAT Gateways
Resource Associations
Network Interfaces
Deployment Steps
1. Initialize Terraform

Download the required providers and modules:

bash
terraform init

2. Format Terraform Files
bash
terraform fmt -recursive

3. Validate Configuration
bash
terraform validate

4. Generate Execution Plan
bash
terraform plan -var-file="dev.tfvars"

5. Deploy Infrastructure

After reviewing the execution plan:

bash
terraform apply -var-file="dev.tfvars"

6. Destroy Infrastructure

To remove the resources managed by this Terraform configuration:

bash
terraform destroy -var-file="dev.tfvars"


Warning: Destroying infrastructure permanently removes the managed Azure resources.

Dependency Flow

Terraform uses the following dependency sequence:

text
Resource Group
      |
      v
Virtual Network
      |
      v
    Subnets
      |
      +----------------+
      |                |
      v                v
     NSG          NAT Gateway
      |                |
      v                v
NSG Association   NAT Association
                       |
                       v
                  Public IP

Subnets + Public IP
        |
        v
       NIC

Important Notes
All resource names and configurations are maintained in dev.tfvars.
Module declarations are maintained in main.tf.
Azure resource lookups are maintained in data.tf.
Variable declarations are maintained in variables.tf.
Provider configuration is maintained in providers.tf.
<<<<<<< HEAD
**Data
=======
Data sources retrieve Azure resource IDs for module associations.
Ensure resource names and Resource Group names match across configurations.
Review the Terraform plan before applying any infrastructure changes.
Best Practices
Use reusable Terraform modules.
Keep environment-specific values separate from Terraform code.
Avoid hardcoding sensitive information.
Use remote Terraform state storage for team collaboration.
Use version control for infrastructure code.
Review Terraform plans before deployment.
Avoid committing .terraform/, state files, and sensitive credentials to Git.
Author
Project: Azure Infrastructure Automation
Technology: Terraform, Microsoft Azure, Azure CLI, GitHub
Environment: Development
License

This project is intended for learning, development, and infrastructure automation purposes.
>>>>>>> 1b3d6bd (Add Azure infrastructure README)
