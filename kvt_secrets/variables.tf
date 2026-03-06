variable "global_settings" {
  type = any
  default = {}
}

variable "resource_groups" {
  type    = any
  default = {}
}

variable "remote_states" {
  type = any
  default = {}
}

variable "storage_accounts" {
  type    = any
  default = {}
}
variable "key_vaults" {
  type    = any
  default = {}
}

variable "user_assigned_identities" {
  type    = any
  default = {}
}

variable "role_assignments" {
  type = any
  default = {}
}

variable "custom_role_definitions" {
  type = any
  default = {}
}

variable "azuredevops_service_endpoints" {
  type = any
  default = {}
}

variable "azuredevops_variable_groups" {
  type = any
  default = {}
}

variable "virtual_networks" {
  type = any
  default = {}
}

variable "mssql_servers" {
  type = any
  default = {}
}

variable "redis_enterprise_clusters" {
  type = any
  default = {}
}

variable "windows_virtual_machines" {
  type = any
  default = {}
}