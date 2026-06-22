output "tgw_id"             { value = try(aws_ec2_transit_gateway.this[0].id, null) }
output "tgw_attachment_id"  { value = try(aws_ec2_transit_gateway_vpc_attachment.this[0].id, null) }
output "tgw_route_table_id" { value = try(aws_ec2_transit_gateway_route_table.this[0].id, null) }
