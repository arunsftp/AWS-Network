# AWS Network Terraform

Production-grade AWS network infrastructure managed with Terraform.

## Repository Structure

```
aws-network-terraform/
├── modules/                    # Reusable Terraform modules
│   ├── vpc/                    # VPC and core networking
│   ├── subnets/                # Subnet layout (public/private/intra)
│   ├── routing/                # Route tables and associations
│   ├── security-groups/        # Security group definitions
│   ├── nat-gateway/            # NAT Gateway for private subnets
│   ├── transit-gateway/        # TGW for multi-VPC / on-prem connectivity
│   └── endpoints/              # VPC Endpoints (S3, ECR, SSM, etc.)
├── environments/               # Per-environment root modules
│   ├── dev/
│   ├── staging/
│   └── prod/
├── policies/                   # IAM / resource policies (JSON)
└── scripts/                    # Helper scripts (plan, apply, drift-detect)
```

## Usage

```bash
cd environments/dev
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

## Requirements
- Terraform >= 1.5
- AWS Provider >= 5.0
- Remote state in S3 + DynamoDB lock table
