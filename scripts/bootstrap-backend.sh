#!/usr/bin/env bash
set -euo pipefail

terraform -chdir=bootstrap init
terraform -chdir=bootstrap apply
