output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "cluster_oidc_provider_arn" {
  value = module.eks.oidc_provider_arn
}

output "ecr_repositories" {
  value = { for name, repo in aws_ecr_repository.services : name => repo.repository_url }
}

output "postgres_endpoint" {
  value = aws_db_instance.postgres.address
}

output "postgres_master_secret_arn" {
  value = try(aws_db_instance.postgres.master_user_secret[0].secret_arn, null)
}

output "redis_endpoint" {
  value = aws_elasticache_replication_group.redis.primary_endpoint_address
}

output "msk_bootstrap_brokers" {
  value = aws_msk_cluster.kafka.bootstrap_brokers_sasl_iam
}

output "shared_secret_arn" {
  value = aws_secretsmanager_secret.platform_shared.arn
}

output "logs_bucket" {
  value = aws_s3_bucket.logs.bucket
}

output "backups_bucket" {
  value = aws_s3_bucket.backups.bucket
}

output "artifacts_bucket" {
  value = aws_s3_bucket.artifacts.bucket
}

output "kms_key_arn" {
  value = aws_kms_key.platform.arn
}

output "certificate_arn" {
  value = try(aws_acm_certificate_validation.public[0].certificate_arn, null)
}

output "waf_arn" {
  value = try(aws_wafv2_web_acl.public[0].arn, null)
}
