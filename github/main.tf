locals {
  repositories = {
    "ecommerce-apps" = {
      variables = {
        AWS_REGION        = var.aws_region
        GITOPS_REPOSITORY = "${var.github_owner}/platform-gitops"
      }
    }
    "platform-infra" = {
      variables = {
        AWS_REGION = var.aws_region
      }
    }
    "platform-gitops" = {
      variables = {}
    }
  }

  environment_matrix = {
    for pair in setproduct(keys(local.repositories), var.environments) :
    "${pair[0]}:${pair[1]}" => {
      repository  = pair[0]
      environment = pair[1]
    }
  }

  repository_variables = merge([
    for repository_name, config in local.repositories : {
      for variable_name, value in config.variables :
      "${repository_name}:${variable_name}" => {
        repository    = repository_name
        variable_name = variable_name
        value         = value
      }
    }
  ]...)
}

resource "github_repository_environment" "environment" {
  for_each = local.environment_matrix

  repository  = each.value.repository
  environment = each.value.environment

  prevent_self_review = each.value.environment == "prod"
}

resource "github_actions_variable" "repository" {
  for_each = local.repository_variables

  repository    = each.value.repository
  variable_name = each.value.variable_name
  value         = each.value.value
}

resource "github_branch_protection" "main" {
  for_each = local.repositories

  repository_id = each.key
  pattern       = var.default_branch

  allows_deletions                = false
  allows_force_pushes             = false
  require_conversation_resolution = true

  required_pull_request_reviews {
    dismiss_stale_reviews           = true
    required_approving_review_count = 1
    require_last_push_approval      = false
  }

  dynamic "required_status_checks" {
    for_each = length(lookup(var.required_status_checks, each.key, [])) > 0 ? [lookup(var.required_status_checks, each.key, [])] : []
    content {
      strict   = true
      contexts = required_status_checks.value
    }
  }
}
