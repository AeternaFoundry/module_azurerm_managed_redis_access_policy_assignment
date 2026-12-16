variable "managed_redis_access_policy_assignments" {
  description = <<EOT
Map of managed_redis_access_policy_assignments, attributes below
Required:
    - managed_redis_id
    - object_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    managed_redis_id = string
    object_id        = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_redis_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignments : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.object_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
}

