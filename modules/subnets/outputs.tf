output "public_subnet_ids"    { value = [for s in aws_subnet.public  : s.id] }
output "private_subnet_ids"   { value = [for s in aws_subnet.private : s.id] }
output "intra_subnet_ids"     { value = [for s in aws_subnet.intra   : s.id] }
output "public_subnet_cidrs"  { value = [for s in aws_subnet.public  : s.cidr_block] }
output "private_subnet_cidrs" { value = [for s in aws_subnet.private : s.cidr_block] }
