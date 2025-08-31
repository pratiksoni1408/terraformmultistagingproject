terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.42.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "854069ab-e5a9-41bf-854f-a8805c9e9943"
}

module "resourcegroup" {

  source    = "./resourcegroup"
  base_name = "pratik1"
  location  = "West US"
}

module "storageaccount" {
  source              = "./storageaccount"
  location            = "West US"
  base_name           = "pratikstorageacct1"
  resource_group_name = module.resourcegroup.rg_name_output

}