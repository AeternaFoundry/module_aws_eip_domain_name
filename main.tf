resource "aws_eip_domain_name" "eip_domain_names" {
  for_each = var.eip_domain_names

  allocation_id = each.value.allocation_id
  domain_name   = each.value.domain_name
  region        = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

