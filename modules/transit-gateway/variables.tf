variable "name"               { type = string }
variable "vpc_id"             { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "create_tgw"         { type = bool; default = false }
variable "amazon_side_asn"    { type = number; default = 64512 }
variable "tags"               { type = map(string); default = {} }
