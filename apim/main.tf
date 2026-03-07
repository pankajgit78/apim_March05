terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.111"
    }
  }
}

provider "azurerm" {
  features {}
}

# Data sources for existing resources
data "azurerm_subnet" "apim" {
  for_each = var.apim_instances

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.vnet_rg
}

data "azurerm_log_analytics_workspace" "apim" {
  for_each = {
    for k, v in var.apim_instances : k => v
    if v.enable_diagnostics
  }

  name                = each.value.log_analytics_workspace_name
  resource_group_name = each.value.log_analytics_workspace_rg
}

data "azurerm_application_insights" "apim" {
  for_each = {
    for k, v in var.apim_instances : k => v
    if v.enable_app_insights
  }

  name                = each.value.app_insights_name
  resource_group_name = each.value.app_insights_rg
}

data "azurerm_key_vault" "apim" {
  for_each = {
    for k, v in var.apim_instances : k => v
    if v.key_vault_name != null
  }

  name                = each.value.key_vault_name
  resource_group_name = each.value.key_vault_rg
}

data "azurerm_private_dns_zone" "apim" {
  for_each = {
    for k, v in var.apim_instances : k => v
    if v.enable_private_endpoint
  }

  name                = each.value.private_dns_zone_name
  resource_group_name = each.value.private_dns_zone_rg
}

# Call the platform module for each APIM instance
module "api_management" {
  source   = "./modules/platform-core-terraform/modules/api_management"
  for_each = var.apim_instances

  key = each.key

  global_settings = {
    location_name    = each.value.location
    application_code = "ciam"  # Add required application code
    environment_code = "npd"   # Add this - extracted from rg-npd-ciam-01-centralus-shared
    global_id        = "01"
    default_tags     = each.value.tags
  }

  remote_services = {}

  services = {
    resource_group = {
      (each.key) = {
        name     = each.value.resource_group_name
        location = each.value.location
      }
    }
    virtual_network = {
      (each.value.vnet_name) = {
        name                = each.value.vnet_name
        resource_group_name = each.value.vnet_rg
        subnet = {
          (each.value.subnet_name) = {
            id = data.azurerm_subnet.apim[each.key].id
          }
        }
      }
    }

    # allow looking up a public IP by key when the instance specifies one
    public_ip = can(each.value.public_ip) && can(each.value.public_ip.key) ? {
      (each.value.public_ip.key) = {
        key = each.value.public_ip.key
      }
    } : {}

    key_vaults = each.value.key_vault_name != null ? {
      (each.value.key_vault_name) = {
        id = data.azurerm_key_vault.apim[each.key].id
      }
    } : {}
  }

  settings = {
    name                 = each.value.name
    contact_email        = each.value.publisher_email
    sku_name             = each.value.sku_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_type = each.value.virtual_network_type
    min_api_version      = each.value.min_api_version
    zones                = each.value.zones
    identity_type        = each.value.identity_type

    key_vaults = each.value.key_vault_name != null ? {
      key = each.value.key_vault_name
    } : null

    key = each.value.key_vault_name
     
    virtual_network = {
      key = each.value.vnet_name
      subnet = {
        key = each.value.subnet_name
      }
    }

    diagnostic_settings = each.value.enable_diagnostics ? {
      (each.key) = {
        log_category_types           = each.value.diagnostic_log_category_types
        metrics                      = each.value.diagnostic_metrics
        # log_analytics_workspace_id   = data.azurerm_log_analytics_workspace.apim[each.key].id
        workspace_id   = data.azurerm_log_analytics_workspace.apim[each.key].id
      }
    } : {}

    apis         = try(each.value.apis, {})
    backends     = try(each.value.backends, {})
    named_values = try(each.value.named_values, {})
    loggers      = try(each.value.logger_diagnostics, {})
  }
}





