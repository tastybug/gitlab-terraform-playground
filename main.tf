# glpat-bJtP21N3w2FYDEEPazsc

terraform {
  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "~> 17.0" # matches your GitLab 17.x instance
    }
  }
}

provider "gitlab" {
  base_url = "http://localhost:8080/"
  token    = "glpat-bJtP21N3w2FYDEEPazsc" # replace with your root PAT
}

resource "gitlab_group" "example" {
  name        = "example-group"
  path        = "example"
  description = "Group created via Terraform"
}

