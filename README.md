# Terraform Day 13

## Overview

This project creates AWS infrastructure using Terraform modules.

## Architecture

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Route Table Association
- Security Group
- EC2 Instance

## Modules

### Network Module

Creates:

- VPC
- Internet Gateway
- Route Table
- Public Subnet
- Route Table Association

### Security Module

Creates:

- Security Group

### EC2 Module

Creates:

- EC2 Instance

## Prerequisites

- Terraform
- AWS Account
- Configured AWS Credentials

## Usage

Initialize:

```bash
terraform init
```

Plan:

```bash
terraform plan -var-file=dev.tfvars
```

Apply:

```bash
terraform apply -var-file=dev.tfvars
```

Destroy:

```bash
terraform destroy -var-file=dev.tfvars
```

## Outputs

- VPC ID
- Subnet ID
- Security Group ID
