Copyright © 2027 CloudOpsVertex Solutions.

All rights reserved.

This repository is published for portfolio and
demonstration purposes. No permission is granted
to commercially reuse, redistribute or modify
the code without prior written consent.

# AWS VPC Foundation with Terraform

A small, reusable starting point for an AWS network: VPC, public and private subnets, internet gateway, public route table and a security group. EC2 creation is optional and disabled by default.

## Architecture

```text
Internet
   |
Internet Gateway
   |
Public Route Table ---- Public Subnet
   |
  VPC ----------------- Private Subnet (no NAT in this cost-conscious demo)
   |
Security Group (restricted ingress)
   |
Optional EC2 instance (disabled by default)
```

## Prerequisites

- Terraform >= 1.5
- AWS CLI configured with a personal sandbox account and least-privilege permissions
- An AWS region supported by your account

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

Review the plan before applying. To create only the network resources:

```bash
terraform apply
```

To opt into an EC2 instance, set `create_instance = true` and provide a valid `ami_id` in `terraform.tfvars`. Restrict `admin_cidr` to your own public IP in CIDR notation; never use `0.0.0.0/0` for SSH.

## Cleanup

```bash
terraform destroy
```

## Cost and security notes

- The default configuration creates network resources but no EC2 instance. AWS may still charge for some resources or data transfer depending on usage and region; check current pricing before applying.
- A NAT Gateway is intentionally omitted because it has an hourly and data-processing cost.
- Use a dedicated sandbox account, MFA and least-privilege IAM. Do not commit credentials, state files or real environment values.
- This is a learning/demo foundation, not a production reference architecture. Add flow logs, endpoints, HA, policy controls and workload-specific controls before production use.
