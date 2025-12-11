terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.54.0"
    }
  }

  # backend "azurerm" {

  #   resource_group_name   = "backend-rg"
  #   storage_account_name  = "backenddevstorage"
  #   container_name        = "backendcontainer"
  #   key                   = "dev.terraform.tfstate"
  #   use_azuread_auth = true
    
  # }

}

provider "azurerm" {
  features {}

  subscription_id = "55e255f2-e37a-47b4-bdc9-8d1f4a8d391c"
}