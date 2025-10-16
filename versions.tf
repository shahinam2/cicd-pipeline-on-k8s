terraform {
  required_version = "~> 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    talos = {
      source  = "siderolabs/talos"
      version = "0.9.0-alpha.0"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "3.0.2"
    }

    local = {
      source  = "hashicorp/local"
      version = "2.5.3"
    }

    null = {
      source  = "hashicorp/null"
      version = "3.2.4"
    }
  }
}
