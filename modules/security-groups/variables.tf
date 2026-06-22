variable "name"                  { type = string }
variable "vpc_id"                { type = string }
variable "vpc_cidr"              { type = string; default = "10.0.0.0/16" }
variable "bastion_allowed_cidrs" { type = list(string); default = [] }
variable "tags"                  { type = map(string); default = {} }
