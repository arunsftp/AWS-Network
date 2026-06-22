variable "project" { 
    type = string 
    }
variable "aws_region" {
  type    = string
  default = "ap-southeast-2"
}
variable "vpc_cidr" { 
    type = string
}
variable "availability_zones" { 
    type = list(string) 
}
variable "public_subnet_cidrs"  { 
    type = list(string) 
}
variable "private_subnet_cidrs"  { 
    type = list(string) 
}
variable "intra_subnet_cidrs"    { 
    type = list(string)
    default = [] 
}
variable "bastion_allowed_cidrs" { 
    type = list(string)
    default = [] 
}
variable "enable_flow_logs" { 
    type = bool
    default = true 
}
variable "create_interface_endpoints" { 
    type = bool
    default = true 
}
variable "create_tgw" { 
    type = bool
    default = false 
}
