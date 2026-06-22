output "nat_gateway_ids"  { value = [for n in aws_nat_gateway.this : n.id] }
output "nat_gateway_eips" { value = [for e in aws_eip.nat : e.public_ip] }
