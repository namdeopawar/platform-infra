#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <dev|staging|prod>"
  exit 1
fi

env_name="$1"

terraform -chdir="envs/${env_name}" init -backend-config=backend.hcl
terraform -chdir="envs/${env_name}" fmt -check
terraform -chdir="envs/${env_name}" validate
terraform -chdir="envs/${env_name}" plan
