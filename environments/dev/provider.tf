terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.27.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "test-rg"
    storage_account_name = "terraformfilestoragee"
    container_name = "terraformstatefile"
    key = "dev.terraform.tfstate"
    
  }
}

provider "azurerm" {
  # Configuration options
  features {}
  subscription_id = ""
}
