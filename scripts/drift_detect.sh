#!/usr/bin/env bash
# Runs plan in check mode — exits non-zero if drift detected
set -euo pipefail
ENV=${1:?Usage: drift_detect.sh <dev|staging|prod>}
cd "$(dirname "$0")/../environments/${ENV}"
terraform init -reconfigure -input=false
terraform plan -var-file="terraform.tfvars" -detailed-exitcode -input=false
