variable "name"                 { type = string }
variable "vpc_id"               { type = string }
variable "availability_zones"   { type = list(string) }
variable "public_subnet_cidrs"  { type = list(string) }
variable "private_subnet_cidrs" { type = list(string) }
variable "intra_subnet_cidrs"   { type = list(string); default = [] }
variable "tags"                 { type = map(string); default = {} }
