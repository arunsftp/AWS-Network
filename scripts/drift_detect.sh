#!/usr/bin/env bash
# Runs plan in check mode; exits 2 when drift exists.
# Usage: ./scripts/drift_detect.sh <target>
# Example aliases: nonprod-bahs, nonprod-serverless, prod-bahs, prod-mgmt, prod-secure, prod-serverless
# Example path: "Production/MGMT/terraform"
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET=${1:?Usage: drift_detect.sh <alias|path-to-terraform-dir>}

resolve_target_dir() {
	case "$1" in
		nonprod-bahs) echo "$ROOT_DIR/NonProduction/BAHS Non-Prod/terraform" ;;
		nonprod-serverless) echo "$ROOT_DIR/NonProduction/Serverless Non-Prod/terraform" ;;
		prod-bahs) echo "$ROOT_DIR/Production/BAHS Prod/terraform" ;;
		prod-mgmt) echo "$ROOT_DIR/Production/MGMT/terraform" ;;
		prod-secure) echo "$ROOT_DIR/Production/Secure Prod/terraform" ;;
		prod-serverless) echo "$ROOT_DIR/Production/Serverless Prod/terraform" ;;
		*) echo "$ROOT_DIR/$1" ;;
	esac
}

TARGET_DIR="$(resolve_target_dir "$TARGET")"

if [[ ! -d "$TARGET_DIR" ]]; then
	echo "ERROR: target terraform directory not found: $TARGET_DIR"
	exit 1
fi

cd "$TARGET_DIR"
terraform init -reconfigure -input=false
terraform plan -var-file="terraform.tfvars" -detailed-exitcode -input=false
