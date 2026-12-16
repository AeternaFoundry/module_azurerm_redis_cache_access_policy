variable "redis_cache_access_policies" {
  description = <<EOT
Map of redis_cache_access_policies, attributes below
Required:
    - name
    - permissions
    - redis_cache_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name           = string
    permissions    = string
    redis_cache_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.redis_cache_access_policies : (
        can(regex("^(/[^/]+/[^/]+)+$", v.redis_cache_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

