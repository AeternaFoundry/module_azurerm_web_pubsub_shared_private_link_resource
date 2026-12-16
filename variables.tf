variable "web_pubsub_shared_private_link_resources" {
  description = <<EOT
Map of web_pubsub_shared_private_link_resources, attributes below
Required:
    - name
    - subresource_name
    - target_resource_id
    - web_pubsub_id
Optional:
    - request_message
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name               = string
    subresource_name   = string
    target_resource_id = string
    web_pubsub_id      = string
    request_message    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_shared_private_link_resources : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_shared_private_link_resources : (
        can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_shared_private_link_resources : (
        v.request_message == null || (length(v.request_message) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

