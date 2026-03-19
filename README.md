# platform-infra

Terraform implementation for AWS infrastructure backing the e-commerce platform.

## What This Repository Provisions

- Terraform remote state bootstrap
- GitHub Actions OIDC federation
- VPC across 3 AZs
- EKS clusters for `dev`, `staging`, and `prod`
- ECR repositories for all services
- RDS PostgreSQL
- ElastiCache Redis
- MSK Kafka
- KMS keys and S3 buckets
- Optional ACM and WAF scaffolding

## Repository Layout

- `bootstrap`: one-time state backend and GitHub OIDC setup
- `github`: GitHub repository environments, variables, and branch protection automation
- `modules/environment`: reusable environment stack
- `envs/dev|staging|prod`: root modules for each environment

## Bootstrap Flow

1. Update bootstrap variables with your GitHub org/repo names and AWS account details.
2. Run `terraform init && terraform apply` in `bootstrap`.
3. Replace placeholder values in each `envs/*/backend.hcl`.
4. Run Terraform from the target environment directory.

## GitHub Requirements

- GitHub environment variables:
  - `AWS_REGION`
- GitHub secrets:
  - `AWS_ROLE_ARN`
- Enable environment protection on `prod`.
