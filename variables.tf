variable "sentinel_data_connector_microsoft_threat_protections" {
  description = <<EOT
Map of sentinel_data_connector_microsoft_threat_protections, attributes below
Required:
    - log_analytics_workspace_id
    - name
Optional:
    - tenant_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    log_analytics_workspace_id = string
    name                       = string
    tenant_id                  = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_microsoft_threat_protections : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_microsoft_threat_protections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_microsoft_threat_protections : (
        v.tenant_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.tenant_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
}

