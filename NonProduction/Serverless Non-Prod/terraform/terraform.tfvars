project    = "myapp"
aws_region = "ap-southeast-2"
vpc_cidr   = "10.20.0.0/16"

availability_zones   = ["ap-southeast-2a", "ap-southeast-2b", "ap-southeast-2c"]
public_subnet_cidrs  = ["10.20.0.0/24",  "10.20.1.0/24",  "10.20.2.0/24"]
private_subnet_cidrs = ["10.20.10.0/23", "10.20.12.0/23", "10.20.14.0/23"]
intra_subnet_cidrs   = ["10.20.20.0/24", "10.20.21.0/24", "10.20.22.0/24"]

bastion_allowed_cidrs      = ["10.0.0.0/8"]
enable_flow_logs           = true
create_interface_endpoints = true
create_tgw                 = true
