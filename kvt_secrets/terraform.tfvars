remote_states = {
  # launchpad = {}
  # data = {}
  network = {}
  # resource_groups = {}
  # network = {
  #   container_name = "network"
  #   resource_group_name = "rg-npd-ciam-01-centralus-core"
  #   storage_account_name = "sanpdciam01uc1coretfbe"
  # }
}

# resource_groups = {
#   data = {}
# }

key_vaults = {
  "vault" = {
      # sku_name = "standard"
      # soft_delete_retention_days = 30
      # enable_rbac_authorization = true
      # public_network_access_enabled = false
      
      # resource_group = {
      #   key = "data"
      #   state_key = "resource_groups"
      # }

      virtual_networks = {
        # key = "connected"
        state_key = "network"
        connected = {
          subnet = [
            "shared-01"
          ]
        }
      }

      network_acls = {
        default_action = "Deny"
        bypass = "AzureServices"
        ip_rules = ["170.167.0.0/16"]
      }

  }
}









