# Public subnets (one per AZ)
resource "aws_subnet" "public" {
  for_each = { for idx, az in var.availability_zones : az => {
    cidr = var.public_subnet_cidrs[idx]
    az   = az
  }}
  vpc_id                  = var.vpc_id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false
  tags = merge(var.tags, {
    Name                     = "${var.name}-public-${each.key}"
    "kubernetes.io/role/elb" = "1"
    Tier                     = "public"
  })
}

# Private subnets (EKS nodes / app workloads)
resource "aws_subnet" "private" {
  for_each = { for idx, az in var.availability_zones : az => {
    cidr = var.private_subnet_cidrs[idx]
    az   = az
  }}
  vpc_id            = var.vpc_id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az
  tags = merge(var.tags, {
    Name                              = "${var.name}-private-${each.key}"
    "kubernetes.io/role/internal-elb" = "1"
    Tier                              = "private"
  })
}

# Intra subnets (databases / no internet egress)
resource "aws_subnet" "intra" {
  for_each = { for idx, az in var.availability_zones : az => {
    cidr = var.intra_subnet_cidrs[idx]
    az   = az
  }}
  vpc_id            = var.vpc_id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az
  tags = merge(var.tags, {
    Name = "${var.name}-intra-${each.key}"
    Tier = "intra"
  })
}
