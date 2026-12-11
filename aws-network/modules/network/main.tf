resource "aws_vpc" "lab" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true



  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-vpc"
  })

  #   tags = {
  #     Name        = "${var.project_name}-vpc"
  #     Environment = var.environment
  #   }
}


// using for each 
resource "aws_subnet" "lab" {
  for_each          = var.subnets
  vpc_id            = aws_vpc.lab.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, each.value.netnum)
  availability_zone = each.value.availability_zone

  tags = {
    Name = "${local.name_prefix}-subnet-${each.key}"
  }
}
# resource "aws_subnet" "subnet_a" {
#   vpc_id            = aws_vpc.lab.id
#   cidr_block        = var.subnet_a_cidr
#   availability_zone = var.subnet_a_az

#   tags = {
#     Name = "${var.project_name}-subnet-a"
#   }
# }

# resource "aws_subnet" "subnet_b" {
#   vpc_id            = aws_vpc.lab.id
#   cidr_block        = var.subnet_b_cidr
#   availability_zone = var.subnet_b_az

#   tags = {
#     Name = "${var.project_name}-subnet-b"
#   }
# }

resource "aws_internet_gateway" "lab" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "${local.name_prefix}-private-rt"
  }
}

resource "aws_route" "internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.lab.id
}

resource "aws_route_table_association" "public" {
  for_each = local.public_subnets

  subnet_id      = aws_subnet.lab[each.key].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  for_each = local.private_subnets

  subnet_id      = aws_subnet.lab[each.key].id
  route_table_id = aws_route_table.private.id
}