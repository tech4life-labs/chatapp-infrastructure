terraform {
  backend "azurerm" {
    storage_account_name = "sttfstateprd1"
    container_name       = "chatapp-infra"
    key                  = "terraform.tfstate"
    use_azuread_auth     = true
  }

  required_providers {
    azapi = {
      source  = "azure/azapi"
      version = "~> 2.14.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16.0"
    }
  }

  required_version = ">= 1.17.3"
}
