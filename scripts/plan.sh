#!/usr/bin/env bash
# Usage: ./scripts/plan.sh <env>   e.g. ./scripts/plan.sh dev
set -euo pipefail
ENV=${1:?Usage: plan.sh <dev|staging|prod>}
cd "$(dirname "$0")/../environments/${ENV}"
terraform init -reconfigure
terraform plan -var-file="terraform.tfvars" -out="${ENV}.tfplan"
echo "Plan written to environments/${ENV}/${ENV}.tfplan"
