# Public route table
resource "aws_route_table" "public" {
  vpc_id = var.vpc_id
  tags   = merge(var.tags, { Name = "${var.name}-rt-public" })
}

resource "aws_route" "public_igw" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.internet_gateway_id
}

resource "aws_route_table_association" "public" {
  for_each       = toset(var.public_subnet_ids)
  subnet_id      = each.value
  route_table_id = aws_route_table.public.id
}

# Private route tables — one per subnet for HA NAT routing
resource "aws_route_table" "private" {
  for_each = { for idx, id in var.private_subnet_ids : idx => id }
  vpc_id   = var.vpc_id
  tags     = merge(var.tags, { Name = "${var.name}-rt-private-${each.key}" })
}

resource "aws_route" "private_nat" {
  for_each               = { for idx, id in var.private_subnet_ids : idx => id }
  route_table_id         = aws_route_table.private[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_ids[each.key]
}

resource "aws_route_table_association" "private" {
  for_each       = { for idx, id in var.private_subnet_ids : idx => id }
  subnet_id      = each.value
  route_table_id = aws_route_table.private[each.key].id
}

# Intra route table (no default route — fully isolated)
resource "aws_route_table" "intra" {
  count  = length(var.intra_subnet_ids) > 0 ? 1 : 0
  vpc_id = var.vpc_id
  tags   = merge(var.tags, { Name = "${var.name}-rt-intra" })
}

resource "aws_route_table_association" "intra" {
  for_each       = toset(var.intra_subnet_ids)
  subnet_id      = each.value
  route_table_id = aws_route_table.intra[0].id
}
