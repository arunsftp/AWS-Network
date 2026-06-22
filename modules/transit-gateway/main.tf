resource "aws_ec2_transit_gateway" "this" {
  count                           = var.create_tgw ? 1 : 0
  description                     = "${var.name} Transit Gateway"
  amazon_side_asn                 = var.amazon_side_asn
  auto_accept_shared_attachments  = "disable"
  default_route_table_association = "disable"
  default_route_table_propagation = "disable"
  dns_support                     = "enable"
  vpn_ecmp_support                = "enable"
  tags                            = merge(var.tags, { Name = "${var.name}-tgw" })
}

resource "aws_ec2_transit_gateway_vpc_attachment" "this" {
  count              = var.create_tgw ? 1 : 0
  transit_gateway_id = aws_ec2_transit_gateway.this[0].id
  vpc_id             = var.vpc_id
  subnet_ids         = var.private_subnet_ids
  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false
  tags = merge(var.tags, { Name = "${var.name}-tgw-attach" })
}

resource "aws_ec2_transit_gateway_route_table" "this" {
  count              = var.create_tgw ? 1 : 0
  transit_gateway_id = aws_ec2_transit_gateway.this[0].id
  tags               = merge(var.tags, { Name = "${var.name}-tgw-rt" })
}
