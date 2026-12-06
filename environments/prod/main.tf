terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

module "india_network" {
  source             = "../../modules/network"
  region_name        = "india"
  location           = "Central India"
  vnet_address_space = ["10.10.0.0/16"]
}

module "usa_network" {
  source             = "../../modules/network"
  region_name        = "usa"
  location           = "East US"
  vnet_address_space = ["10.20.0.0/16"]
}
