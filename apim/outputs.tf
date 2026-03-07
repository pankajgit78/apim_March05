output "apim_instances" {
  description = "API Management instances"
  value = {
    for k, v in module.api_management : k => {
      id          = v.id
      name        = v.name
      location    = v.location
      gateway_url = v.gateway_url
      loggers     = v.loggers
    }
  }
}




# output "apim_ids" {
#   description = "Map of APIM instance keys to their resource IDs."
#   value = {
#     for k, v in module.api_management : k => v.id
#   }
# }

# output "apim_names" {
#   description = "Map of APIM instance keys to their names."
#   value = {
#     for k, v in module.api_management : k => v.name
#   }
# }

# output "apim_locations" {
#   description = "Map of APIM instance keys to their locations."
#   value = {
#     for k, v in module.api_management : k => v.location
#   }
# }

# output "apim_gateway_urls" {
#   description = "Map of APIM instance keys to their gateway URLs."
#   value = {
#     for k, v in module.api_management : k => v.gateway_url
#   }
# }

# output "apim_loggers" {
#   description = "Map of APIM instance keys to their logger sub-module outputs."
#   value = {
#     for k, v in module.api_management : k => v.loggers
#   }
# }