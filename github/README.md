# GitHub Repository Automation

This Terraform stack manages baseline GitHub repository settings for:

- `ecommerce-apps`
- `platform-infra`
- `platform-gitops`

## What It Configures

- repository environments: `dev`, `staging`, `prod`
- branch protection on `main`
- baseline Actions variables

## Authentication

Export a GitHub token with repository administration permissions:

```bash
export GITHUB_TOKEN=your_token_here
```

For GitHub Actions in this repository, store the same token as:

- `ADMIN_GITHUB_TOKEN`

## Usage

```bash
terraform -chdir=github init
terraform -chdir=github plan
terraform -chdir=github apply
```

## Notes

- `platform-gitops` has a stable required status check preconfigured: `validate`
- matrix job names in `ecommerce-apps` and `platform-infra` can vary; add those exact check names in `terraform.tfvars` after the workflows have run at least once
