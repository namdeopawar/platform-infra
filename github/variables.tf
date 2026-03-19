variable "github_owner" {
  type    = string
  default = "namdeopawar"
}

variable "default_branch" {
  type    = string
  default = "main"
}

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "environments" {
  type    = list(string)
  default = ["dev", "staging", "prod"]
}

variable "required_status_checks" {
  type = map(list(string))
  default = {
    "ecommerce-apps"  = []
    "platform-infra"  = []
    "platform-gitops" = ["validate"]
  }
}
