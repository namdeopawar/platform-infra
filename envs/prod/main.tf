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
  env                  = "prod"
  region               = "ap-south-1"
  vpc_cidr             = "10.30.0.0/16"
  single_nat_gateway   = false
  eks_instance_types   = ["m6i.large"]
  eks_desired_size     = 3
  eks_min_size         = 3
  eks_max_size         = 8
  rds_instance_class   = "db.r6g.large"
  redis_node_type      = "cache.r6g.large"
  msk_instance_type    = "kafka.m5.large"
  enable_public_waf    = true
  service_repositories = ["api-gateway", "identity-service", "catalog-service", "inventory-service", "cart-service", "order-service", "payment-service", "shipping-service", "notification-service", "recommendation-service"]
}
