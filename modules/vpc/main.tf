resource "aws_vpc" "this" {
  cidr_block           = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = merge(var.tags, { Name = "${var.name}-vpc" })
}

resource "aws_internet_gateway" "this" {
  count  = var.create_igw ? 1 : 0
  vpc_id = aws_vpc.this.id
  tags   = merge(var.tags, { Name = "${var.name}-igw" })
}

# Explicitly restrict the default security group
resource "aws_default_security_group" "deny_all" {
  vpc_id = aws_vpc.this.id
  tags   = merge(var.tags, { Name = "${var.name}-default-sg-deny" })
}

# VPC Flow Logs -> CloudWatch
resource "aws_flow_log" "this" {
  count                = var.enable_flow_logs ? 1 : 0
  vpc_id               = aws_vpc.this.id
  traffic_type         = "ALL"
  iam_role_arn         = var.flow_log_iam_role_arn
  log_destination      = var.flow_log_destination_arn
  log_destination_type = var.flow_log_destination_type
  tags                 = merge(var.tags, { Name = "${var.name}-flow-logs" })
}
