terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.54.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg01"
    storage_account_name = "umardevstorage01"
    container_name       = "umarcontainer001"
    key                  = "dev.prepod.terraform.tfstate"
    use_azuread_auth = true
  }
}

provider "azurerm" {
  features {}

  subscription_id = "55e255f2-e37a-47b4-bdc9-8d1f4a8d391c"
}