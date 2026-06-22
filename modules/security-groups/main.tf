# Bastion / jump host
resource "aws_security_group" "bastion" {
  name        = "${var.name}-sg-bastion"
  description = "Bastion host – SSH from approved CIDRs only"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22; to_port = 22; protocol = "tcp"
    cidr_blocks = var.bastion_allowed_cidrs
  }
  egress {
    from_port   = 0; to_port = 0; protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = merge(var.tags, { Name = "${var.name}-sg-bastion" })
}

# Public ALB
resource "aws_security_group" "alb" {
  name        = "${var.name}-sg-alb"
  description = "Public ALB – HTTPS/HTTP from internet"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 443; to_port = 443; protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80; to_port = 80; protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0; to_port = 0; protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = merge(var.tags, { Name = "${var.name}-sg-alb" })
}

# Application / EKS worker nodes
resource "aws_security_group" "app" {
  name        = "${var.name}-sg-app"
  description = "App tier – accept traffic from ALB only"
  vpc_id      = var.vpc_id

  ingress {
    description     = "From ALB"
    from_port       = 8080; to_port = 8080; protocol = "tcp"
    security_groups = [aws_security_group.alb.id]
  }
  egress {
    from_port   = 0; to_port = 0; protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = merge(var.tags, { Name = "${var.name}-sg-app" })
}

# Database tier (RDS / Aurora)
resource "aws_security_group" "db" {
  name        = "${var.name}-sg-db"
  description = "DB tier – PostgreSQL from app tier only"
  vpc_id      = var.vpc_id

  ingress {
    description     = "PostgreSQL"
    from_port       = 5432; to_port = 5432; protocol = "tcp"
    security_groups = [aws_security_group.app.id]
  }
  tags = merge(var.tags, { Name = "${var.name}-sg-db" })
}

# VPC Endpoints
resource "aws_security_group" "endpoints" {
  name        = "${var.name}-sg-endpoints"
  description = "Allow HTTPS to VPC interface endpoints"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTPS from VPC"
    from_port   = 443; to_port = 443; protocol = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }
  tags = merge(var.tags, { Name = "${var.name}-sg-endpoints" })
}
