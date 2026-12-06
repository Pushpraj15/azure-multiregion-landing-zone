# 🌐 Azure Multi-Region Landing Zone (India & USA)

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6.0-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Azure-India%20%26%20USA-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)

Modular Terraform Infrastructure-as-Code (IaC) implementing an enterprise **Multi-Region Azure Landing Zone** across **Central India** and **East US**, fronted by **Azure Front Door** and **WAF Application Gateways**.

## 🏗️ Architecture Overview

```mermaid
flowchart LR
    Users((Users)) --> AFD[Azure Front Door]
    AFD --> WAF_IN[App Gateway WAF - India]
    AFD --> WAF_US[App Gateway WAF - USA]
    WAF_IN --> FE_IN[Frontend Subnet + NSG]
    FE_IN --> ILB_IN[Internal Load Balancer]
    ILB_IN --> BE_IN[Backend Subnet + NSG]
    BE_IN --> DB_IN[Database Subnet + NSG]
    Admin((Admin)) --> BAS[Azure Bastion]
    BAS --> BE_IN
    BAS --> DB_IN
```

## 📁 Repository Structure

```text
azure-multiregion-landing-zone/
├── modules/
│   ├── network/          # VNet, 4-tier Subnets, NSGs, Internal LB, Bastion
│   └── security/         # Azure Firewall, Key Vault, Azure Policy
├── environments/
│   ├── dev/              # Dev environment tfvars.example
│   ├── uat/              # UAT environment tfvars.example
│   └── prod/             # Production multi-region root module
├── .gitignore
├── LICENSE
└── README.md
```

## 🚀 Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
