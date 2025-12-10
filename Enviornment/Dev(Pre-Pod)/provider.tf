terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.54.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "RG-001"
    storage_account_name = "storageaccountumar007"
    container_name       = "umarcontainer"
    key                  = "pre-prod-terraform.tfstate"
    use_azuread_auth = true
  }
}

provider "azurerm" {
  features {}

  subscription_id = "55e255f2-e37a-47b4-bdc9-8d1f4a8d391c"
}