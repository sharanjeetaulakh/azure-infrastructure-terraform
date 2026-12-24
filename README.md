# ☁️ AZURE INFRASTRUCTURE AUTOMATION

### 🚀 Terraform | Microsoft Azure | Infrastructure as Code

![Azure](https://img.shields.io/badge/Azure-Cloud-0078D4?style=for-the-badge&logo=microsoftazure)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform)
![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04-E95420?style=for-the-badge&logo=ubuntu)

---

## 🌟 Project Overview

This project automates Azure infrastructure deployment using Terraform and reusable modules.

It provisions networking, security, NAT Gateway, Public IP, Network Interfaces and Linux Virtual Machines.

## 🏗️ Architecture

```text
             MICROSOFT AZURE
                    |
               RESOURCE GROUP
                    |
               VIRTUAL NETWORK
                    |
          +---------+---------+
          |         |         |
       WEB SUBNET APP SUBNET DB SUBNET
          |         |         |
         NSG       NSG      SECURITY
          |         |         |
          +---------+---------+
                    |
                NAT GATEWAY
                    |
                 PUBLIC IP
                    |
                   NIC
                    |
                 LINUX VM
                UBUNTU 22.04
