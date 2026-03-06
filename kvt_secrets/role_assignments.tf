locals {
  # group = var.global_settings.environment_code == "npd" ? "ciam-npd-${var.global_settings.environment_code}-MIDBAccess" : "ciam-prd-${var.global_settings.environment_code}-MIDBAccess"
  
  role_assignments = {
    key_vault = [
      {
        key = "vault"
        roles = {
          "Key Vault Administrator" = {
            client = [
              {
                key = "current"
              }
            ]
            azuread_user = [
              {
                key = "sunilchoudhary-z@costco.com"
              },
              {
                key = "chandanyadav-z@costco.com"
              },
              {
                key = "pankajrathore-z@costco.com"
              },
              {
                key = "samonkar-z@costco.com"
              }
            ]
            client = [
              {
                key = "current"
              }
            ]
          }
          "Key Vault Secrets Officer" = {
            client = [
              {
                key = "current"
              }
            ]
            azuread_user = [
              {
                key = "sunilchoudhary-z@costco.com"
              }
            ]
            
          }
          "Key Vault Secrets User" = {
            # azuread_group = [
            #   {
            #     key = local.group
            #   }
            # ]
          }
        }
      },
      {
        key = "ciametratoken"
        roles = {
          "Key Vault Administrator" = {
            client = [
              {
                key = "current"
              }
            ]
            azuread_user = [
              {
                key = "ssalunke@costco.com"
              },
              {
                key = "ssalunke-z@costco.com"
              },
              {
                key = "sunilchoudhary-z@costco.com"
              }
            ]
          }
        }
      }
    ]
  }
}
