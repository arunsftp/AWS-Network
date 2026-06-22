variable "name"       { type = string }
variable "cidr_block" { type = string }
variable "create_igw" { type = bool; default = true }
variable "tags"        { type = map(string); default = {} }

variable "enable_flow_logs"           { type = bool;   default = true }
variable "flow_log_iam_role_arn"      { type = string; default = "" }
variable "flow_log_destination_arn"   { type = string; default = "" }
variable "flow_log_destination_type"  { type = string; default = "cloud-watch-logs" }
