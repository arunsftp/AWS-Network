output "vpc_id"             { value = module.vpc.vpc_id }
output "public_subnet_ids"  { value = module.subnets.public_subnet_ids }
output "private_subnet_ids" { value = module.subnets.private_subnet_ids }
output "intra_subnet_ids"   { value = module.subnets.intra_subnet_ids }
output "nat_gateway_ids"    { value = module.nat_gateway.nat_gateway_ids }
output "alb_sg_id"          { value = module.security_groups.alb_sg_id }
output "app_sg_id"          { value = module.security_groups.app_sg_id }
output "db_sg_id"           { value = module.security_groups.db_sg_id }
