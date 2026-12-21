terraform {
  required_version = ">= 1.9"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "= 3.6.3"
    }
    vmmanager6 = {
      source  = "Igrishunin/vmmanager6"
      version = ">= 1.0.0"
    }
  }
}