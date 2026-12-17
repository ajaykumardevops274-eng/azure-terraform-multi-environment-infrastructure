terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "nextops-pipeline-rg"
    storage_account_name = "nextopspipeline12321"
    container_name       = "tfstate"
    key                  = "new-prod.tfstate"
  }
}

provider "azurerm" {
  features {}
}