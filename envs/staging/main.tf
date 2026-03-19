terraform {
  required_version = ">= 1.7.0"

  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.90"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "environment" {
  source = "../../modules/environment"

  project_name         = "ecommerce-platform"
  env                  = "staging"
  region               = "ap-south-1"
  vpc_cidr             = "10.20.0.0/16"
  single_nat_gateway   = false
  eks_instance_types   = ["t3.large"]
  eks_desired_size     = 2
  eks_min_size         = 2
  eks_max_size         = 6
  rds_instance_class   = "db.t4g.medium"
  redis_node_type      = "cache.t4g.small"
  msk_instance_type    = "kafka.t3.small"
  enable_public_waf    = true
  service_repositories = ["api-gateway", "identity-service", "catalog-service", "inventory-service", "cart-service", "order-service", "payment-service", "shipping-service", "notification-service", "recommendation-service"]
}
