apim_instances = {

  # ── Dev Environment ────────────────────────────────────────────────────────
  apim-dev = {
    name                = "apim-platform-dev"
    resource_group_name = "rg-npd-ciam-01-centralus-shared"
    location            = "centralus"
    sku_name            = "Premium_3"
    publisher_name      = "Costco"
    publisher_email     = "sameersalunke@costco.com"
    identity_type       = "SystemAssigned"

    # VNet Integration – switch to External so management endpoint is reachable
    # (change was originally Internal which caused the provider to error).
    virtual_network_type = "External"
    vnet_name            = "vnet-npd-CIAM-CentralUS"
    vnet_rg              = "rg-npd-ciam-01-centralus-shared"
    subnet_name          = "snet-npd-ciam-01-centralus-shared-02"

    # optional public IP assignment; service will pick up its management
    # endpoint on the public internet.  The key should refer to a public_ip
    # defined in your network/terraform.tfvars (create one if needed).
    public_ip = {
      key = "apim-dev-pip"      # replace with a real key you defined
    }

    # Private Endpoint
    enable_private_endpoint = true
    private_dns_zone_name   = "privatelink.azure-api.net"
    private_dns_zone_rg     = "rg-npd-ciam-01-centralus-shared"

    # Diagnostics
    enable_diagnostics           = true
    log_analytics_workspace_name = "log-npd-ciam-01-centralus-core"
    log_analytics_workspace_rg   = "rg-npd-ciam-01-centralus-logs"

    # Application Insights
    enable_app_insights = true
    app_insights_name   = "appi-npd-ciam-01-centralus-CiamAPI"
    app_insights_rg     = "rg-npd-ciam-01-centralus-logs"

    # Key Vault
    key_vault_name = "kvnpdciam01uc1vault"
    key_vault_rg   = "rg-npd-ciam-01-centralus-shared"

    tags = {
      environment = "npd"
      managed_by  = "terraform"
      team        = "platform-sre"
    }

    # add APIs to be provisioned inside this APIM instance
    # an empty map results in no APIs; below is a minimal "blank" API example
    apis = {
      blank = {
        api_display_name          = "Blank API"
        api_path                  = "blank"
        api_revision              = "1"
        protocols                 = ["https"]
        # inline OpenAPI document must use a JSON content format, not the
        # "-link" variants which expect a URL.
        import_api_content_format = "openapi+json"
        import_api_content_value  = <<EOF
{
  "openapi":"3.0.0",
  "info":{"title":"blank","version":"1.0"},
  "paths":{}
}
EOF
      }
    }

    # specify any backends that APIM should know about; key names are
    # arbitrary identifiers used within APIs and policies
    backends = {
      webapp = {
        # APIM backend '%protocol%' supports only http or soap; use http even
        # if the actual URL is HTTPS
        protocol    = "http"
        backend_url = "https://app-npd-ciam-01-centralus-ciamwebappnpd.azurewebsites.net/"  # replace with actual web app hostname
        # tls validation options are optional and default to true
        validate_certificate_chain = true
        validate_certificate_name  = true
      }
    }
  }
}

  # ── QA Environment ─────────────────────────────────────────────────────────
#   apim-qa = {
#     name                = "apim-platform-qa"
#     resource_group_name = "rg-apim-qa"
#     location            = "eastus"
#     sku_name            = "Developer_1"
#     publisher_name      = "IT DigOps SRE"
#     publisher_email     = "sre-qa@contoso.com"
#     identity_type       = "SystemAssigned"

#     # VNet Integration – Internal mode
#     virtual_network_type = "Internal"
#     vnet_name            = "vnet-platform-qa"
#     vnet_rg              = "rg-network-qa"
#     subnet_name          = "snet-apim-qa"

#     # Private Endpoint
#     enable_private_endpoint = true
#     private_dns_zone_name   = "privatelink.azure-api.net"
#     private_dns_zone_rg     = "rg-dns-qa"

#     # Diagnostics
#     enable_diagnostics           = true
#     log_analytics_workspace_name = "law-platform-qa"
#     log_analytics_workspace_rg   = "rg-monitoring-qa"

#     # Application Insights
#     enable_app_insights = true
#     app_insights_name   = "ai-platform-qa"
#     app_insights_rg     = "rg-monitoring-qa"

#     # Key Vault
#     key_vault_name = "kv-apim-qa"
#     key_vault_rg   = "rg-security-qa"

#     tags = {
#       environment = "qa"
#       managed_by  = "terraform"
#       team        = "platform-sre"
#     }
#   }

#   # ── Prod Environment ───────────────────────────────────────────────────────
#   apim-prod = {
#     name                = "apim-platform-prod"
#     resource_group_name = "rg-apim-prod"
#     location            = "eastus"
#     sku_name            = "Premium_2"
#     publisher_name      = "IT DigOps SRE"
#     publisher_email     = "sre-prod@contoso.com"
#     identity_type       = "SystemAssigned"
#     zones               = ["1", "2"]

#     # VNet Integration – Internal mode
#     virtual_network_type = "Internal"
#     vnet_name            = "vnet-platform-prod"
#     vnet_rg              = "rg-network-prod"
#     subnet_name          = "snet-apim-prod"

#     # Private Endpoint
#     enable_private_endpoint = true
#     private_dns_zone_name   = "privatelink.azure-api.net"
#     private_dns_zone_rg     = "rg-dns-prod"

#     # Diagnostics
#     enable_diagnostics           = true
#     log_analytics_workspace_name = "law-platform-prod"
#     log_analytics_workspace_rg   = "rg-monitoring-prod"

#     # Application Insights
#     enable_app_insights = true
#     app_insights_name   = "ai-platform-prod"
#     app_insights_rg     = "rg-monitoring-prod"

#     # Key Vault
#     key_vault_name = "kv-apim-prod"
#     key_vault_rg   = "rg-security-prod"

#     tags = {
#       environment = "prod"
#       managed_by  = "terraform"
#       team        = "platform-sre"
#     }
#   }
# }