variable "eip_domain_names" {
  description = <<EOT
Map of eip_domain_names, attributes below
Required:
    - allocation_id
    - domain_name
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    allocation_id = string
    domain_name   = string
    region        = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

