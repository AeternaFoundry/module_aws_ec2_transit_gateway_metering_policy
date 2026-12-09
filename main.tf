resource "aws_ec2_transit_gateway_metering_policy" "ec2_transit_gateway_metering_policies" {
  for_each = var.ec2_transit_gateway_metering_policies

  transit_gateway_id       = each.value.transit_gateway_id
  middlebox_attachment_ids = each.value.middlebox_attachment_ids
  region                   = each.value.region
  tags                     = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

