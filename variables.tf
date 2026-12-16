variable "api_management_gateway_host_name_configurations" {
  description = <<EOT
Map of api_management_gateway_host_name_configurations, attributes below
Required:
    - api_management_id
    - certificate_id
    - gateway_name
    - host_name
    - name
Optional:
    - http2_enabled
    - request_client_certificate_enabled
    - tls10_enabled
    - tls11_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_id                  = string
    certificate_id                     = string
    gateway_name                       = string
    host_name                          = string
    name                               = string
    http2_enabled                      = optional(bool)
    request_client_certificate_enabled = optional(bool)
    tls10_enabled                      = optional(bool)
    tls11_enabled                      = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_gateway_host_name_configurations : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_gateway_host_name_configurations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.api_management_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_gateway_host_name_configurations : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.gateway_name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_gateway_host_name_configurations : (
        length(v.host_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

