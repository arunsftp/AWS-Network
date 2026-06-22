# One EIP + NAT GW per public subnet (HA across AZs)
resource "aws_eip" "nat" {
  for_each = toset(var.public_subnet_ids)
  domain   = "vpc"
  tags     = merge(var.tags, { Name = "${var.name}-nat-eip-${index(var.public_subnet_ids, each.value)}" })
}

resource "aws_nat_gateway" "this" {
  for_each      = toset(var.public_subnet_ids)
  subnet_id     = each.value
  allocation_id = aws_eip.nat[each.value].id
  tags          = merge(var.tags, { Name = "${var.name}-natgw-${index(var.public_subnet_ids, each.value)}" })
}
