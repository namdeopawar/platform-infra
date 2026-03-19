variable "project_name" {
  type    = string
  default = "ecommerce-platform"
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "state_bucket_name" {
  type        = string
  description = "Globally unique S3 bucket name for Terraform state."
}

variable "state_lock_table_name" {
  type        = string
  description = "DynamoDB table name for Terraform locking."
  default     = "ecommerce-platform-terraform-locks"
}

variable "github_org" {
  type        = string
  description = "GitHub organization or user that owns the repositories."
}

variable "infra_repository_name" {
  type        = string
  description = "Repository name for platform-infra."
  default     = "platform-infra"
}

variable "apps_repository_name" {
  type        = string
  description = "Repository name for ecommerce-apps."
  default     = "ecommerce-apps"
}
