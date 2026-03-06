# locals {
  
#   key_vaults = merge(var.key_vaults, local.env_key_vaults[var.global_settings.environment_code])

#   env_key_vaults = {
#     npd = local.npd_key_vaults
#     qa = {}
#     pre = {}
#     prd = {}
#   }

#   npd_key_vaults = {
#     "vault" = {
#       # sku_name = "standard"
#       # soft_delete_retention_days = 30
#       # enable_rbac_authorization = true
#       # public_network_access_enabled = false
      
#       resource_group = {
#         key = "shared"
#         # state_key = "resource_groups"
#       }

#       virtual_network = {
#         # key = "connected"
#         state_key = "network"
#         connected = {
#           subnet = [
#             "shared-01"
#           ]
#         }
#       }

#       network_acls = {
#         default_action = "Deny"
#         bypass = "AzureServices"
#         ip_rules = ["170.167.0.0/16"]
#       }

#       # corp_dns = true
#       # corp_dns_resource_type = "key_vault"
#     }
    
#     # "ciametratoken" = {
#     #   name = "ciametratoken"
#     #   sku_name = "standard"
#     #   soft_delete_retention_days = 30
#     #   enable_rbac_authorization = true
      
#     #   resource_group = {
#     #     key = "shared"
#     #     state_key = "resource_groups"
#     #   }

#     #   virtual_network = {
#     #     key = "connected"
#     #     state_key = "network"
#     #     subnet = {
#     #       key = "shared-01"
#     #     }
#     #   }

#     #   network_acls = {
#     #     ip_rules = ["170.167.192.133/32"]
#     #     default_action = "Deny"
#     #     bypass = "AzureServices"
#     #   }
#     # }
#   }
# }
