# Bootstrap Checklist

## Before Apply

1. Set the AWS account and region you want to use.
2. Run Terraform in `bootstrap/` to create:
   - state S3 bucket
   - DynamoDB lock table
   - GitHub OIDC provider
   - CI roles
3. Update `envs/dev/backend.hcl`, `envs/staging/backend.hcl`, and `envs/prod/backend.hcl`.
4. Replace any environment sizing defaults if you want different instance classes.

## GitHub Setup

Repository variables:

- `AWS_REGION=ap-south-1`

Repository secrets:

- `AWS_ROLE_ARN=<bootstrap infra CI role ARN>`
- `ADMIN_GITHUB_TOKEN=<token with repository administration permissions>`

Environments:

- `dev`
- `staging`
- `prod`

Require manual approval on `prod`.

## Apply Order

1. `bootstrap`
2. `envs/dev`
3. `envs/staging`
4. `envs/prod`
