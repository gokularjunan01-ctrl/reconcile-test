#!/usr/bin/env bash
set -euo pipefail
ENV=${1:-dev}
cd envs/$ENV
terraform init
terraform validate
terraform plan -out=tfplan
