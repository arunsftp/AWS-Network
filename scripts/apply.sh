#!/usr/bin/env bash
# Usage: ./scripts/apply.sh <env>
set -euo pipefail
ENV=${1:?Usage: apply.sh <dev|staging|prod>}
cd "$(dirname "$0")/../environments/${ENV}"
terraform apply "${ENV}.tfplan"
