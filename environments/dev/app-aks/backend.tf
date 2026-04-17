# backend.tf — Versiones de Terraform, proveedor azurerm y backend de estado para este directorio raíz.
terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.116"
    }
  }

  backend "local" {
    path = "terraform.tfstate"
  }
}
