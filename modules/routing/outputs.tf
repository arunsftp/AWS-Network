output "public_route_table_id"   { value = aws_route_table.public.id }
output "private_route_table_ids" { value = [for rt in aws_route_table.private : rt.id] }
output "intra_route_table_id"    { value = try(aws_route_table.intra[0].id, null) }
