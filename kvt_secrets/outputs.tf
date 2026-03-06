output "resource_group" {
  value = module.main.resource_group
}

# output "storage_account" {
#   value = module.main.storage_account
#   sensitive = true
# }

output "key_vault" {
  value = module.main.key_vault
}

# output "mssql_server" {
#   value = module.main.mssql_server
# }

# output "redis_enterprise_cluster" {
#   value = module.main.redis_enterprise_cluster
# }

# output "private_endpoint" {
#   value = module.main.private_endpoint
# }
