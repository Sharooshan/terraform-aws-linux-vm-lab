# Terraform AWS Linux VM Lab

## Overview

This project provisions AWS infrastructure using Terraform.

Resources Created:

- 2 Linux EC2 Instances
- SSH Key Pair
- Security Group
- Existing VPC
- Existing Subnet

## Security Group Rules

- SSH (TCP Port 22)
- HTTP (TCP Port 80)

## Terraform Concepts Used

- Variables
- count
- EC2
- Security Groups
- Key Pairs

## Commands

terraform init

terraform plan

terraform apply

terraform destroy

## Architecture

Existing VPC
│
├── Existing Subnet
│
├── Security Group
│ ├── Port 22 (SSH)
│ └── Port 80 (HTTP)
│
├── Linux-VM-1
└── Linux-VM-2

## Author

Sharooshan Pathmanathan
