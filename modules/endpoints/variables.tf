variable "name"                       { type = string }
variable "vpc_id"                     { type = string }
variable "region"                     { type = string }
variable "private_subnet_ids"         { type = list(string) }
variable "private_route_table_ids"    { type = list(string) }
variable "endpoint_security_group_id" { type = string; default = "" }
variable "create_interface_endpoints" { type = bool; default = true }
variable "tags"                       { type = map(string); default = {} }
