variable "policy_assignment_lookup" {
  description = <<EOT
Map of policy_assignment_lookup, attributes below
Required:
    - name
    - scope_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name     = string
    scope_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.policy_assignment_lookup : (
        length(trimspace(v.name)) > 0
      )
    ])
    error_message = "must not be empty or only whitespace"
  }
  validation {
    condition = alltrue([
      for k, v in var.policy_assignment_lookup : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.scope_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.scope_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.scope_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.scope_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
}

