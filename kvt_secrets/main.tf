terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0, < 4.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.47.0"
    }
    azapi = {
      source = "Azure/azapi"
    }
    azuredevops = {
      source = "microsoft/azuredevops"
      version = "> 0.11.0"
    }
  }
}


provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
    key_vault {
      purge_soft_delete_on_destroy    = true
      recover_soft_deleted_key_vaults = true
    }
  }
}

provider "azuread" {}
provider "azapi" {}


data "azurerm_client_config" "current" {}

data "azurerm_subscription" "current" {}

data "azuread_client_config" "current" {}


# locals {
#   location_codes = {
#     "eastus"  = "eus"
#     "westus2" = "wus2"
#     "centralus" = "cus"
#   }
# }

# module "remote_service" {
#   source                   = "./modules/platform-core-terraform/modules/_global/remote_service"
#   global_settings          = var.global_settings
#   remote_states            = var.remote_states
# }

module "main" {
  source                   = "./modules/platform-core-terraform"

  settings                 = {}
  remote_states            = var.remote_states
  global_settings          = var.global_settings
  client_config            = data.azurerm_client_config.current
  # key_vaults               = local.key_vaults
  key_vaults               = var.key_vaults
  role_assignments         = local.role_assignments
  resource_groups          = var.resource_groups
}
