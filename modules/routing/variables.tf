variable "name"                { type = string }
variable "vpc_id"              { type = string }
variable "internet_gateway_id" { type = string; default = "" }
variable "public_subnet_ids"   { type = list(string); default = [] }
variable "private_subnet_ids"  { type = list(string); default = [] }
variable "intra_subnet_ids"    { type = list(string); default = [] }
variable "nat_gateway_ids"     { type = list(string); default = [] }
variable "tags"                { type = map(string); default = {} }
