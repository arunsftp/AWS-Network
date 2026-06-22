# AWS Network Terraform

Production-grade AWS network infrastructure managed with Terraform.

## Repository Structure

```
AWS-Network/
├── modules/                              # Reusable Terraform modules
│   ├── vpc/
│   ├── subnets/
│   ├── routing/
│   ├── security-groups/
│   ├── nat-gateway/
│   ├── transit-gateway/
│   └── endpoints/
├── NonProduction/
│   ├── BAHS Non-Prod/
│   │   ├── terraform/                    # Root Terraform stack
│   │   └── pipeline/                     # Azure pipeline definition
│   └── Serverless Non-Prod/
│       ├── terraform/
│       └── pipeline/
├── Production/
│   ├── BAHS Prod/
│   │   ├── terraform/
│   │   └── pipeline/
│   ├── MGMT/
│   │   ├── terraform/
│   │   └── pipeline/
│   ├── Secure Prod/
│   │   ├── terraform/
│   │   └── pipeline/
│   └── Serverless Prod/
│       ├── terraform/
│       └── pipeline/
├── zpolicies/                            # Policy artifacts
└── scripts/                              # Helper scripts (plan, apply, drift-detect)
```

## Usage

```bash
# Plan/apply using aliases
./scripts/plan.sh nonprod-bahs
./scripts/apply.sh nonprod-bahs

# Drift detection
./scripts/drift_detect.sh prod-mgmt

# Or target an explicit terraform root directory
./scripts/plan.sh "Production/MGMT/terraform"
```

## Script Targets

Supported aliases:

- nonprod-bahs
- nonprod-serverless
- prod-bahs
- prod-mgmt
- prod-secure
- prod-serverless

## Terraform State Backend (Azure Blob)

Each root stack uses the Terraform `azurerm` backend with settings defined directly in its `main.tf`.

1. Ensure the configured storage account and container exist.
2. Ensure each stack uses a unique `key` value.
3. Authenticate to Azure (for example, `az login`) before running scripts.

One-time migration per stack:

```bash
cd "Production/MGMT/terraform"
terraform init -migrate-state -reconfigure
```

## Requirements
- Terraform >= 1.5
- AWS Provider >= 5.0
- Remote state in Azure Blob Storage (azurerm backend)
