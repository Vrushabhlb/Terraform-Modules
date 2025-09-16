#################################
# VPC
#################################
resource "aws_vpc" "web_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project}-vpc"
  }
}

#################################
# Public Subnets
#################################
resource "aws_subnet" "public" {
  count                   = 2
  vpc_id                  = aws_vpc.web_vpc.id
  cidr_block              = var.public_subnets[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project}-public-subnet-${count.index + 1}"
  }
}

#################################
# Private Subnets
#################################
resource "aws_subnet" "private" {
  count                   = 2
  vpc_id                  = aws_vpc.web_vpc.id
  cidr_block              = var.private_subnets[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project}-private-subnet-${count.index + 1}"
  }
}

#################################
# Internet Gateway
#################################
resource "aws_internet_gateway" "web_igw" {
  vpc_id = aws_vpc.web_vpc.id

  tags = {
    Name = "${var.project}-igw"
  }
}

#################################
# Public Route Table
#################################
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.web_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.web_igw.id
  }

  tags = {
    Name = "${var.project}-public-rt"
  }
}

# Associate each public subnet with public route table
resource "aws_route_table_association" "public_rt_assoc" {
  count          = 2
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public_rt.id
}

#################################
# Elastic IPs (for NAT Gateways)
#################################
resource "aws_eip" "web_nat_eip" {
  count  = 2
  domain = "vpc"

  tags = {
    Name = "${var.project}-nat-eip-${count.index + 1}"
  }
}

#################################
# NAT Gateways
#################################
resource "aws_nat_gateway" "web_nat_gw" {
  count         = 2
  allocation_id = aws_eip.web_nat_eip[count.index].id
  subnet_id     = aws_subnet.public[count.index].id

  tags = {
    Name = "${var.project}-nat-gw-${count.index + 1}"
  }

  depends_on = [aws_internet_gateway.web_igw]
}

#################################
# Private Route Tables (per AZ)
#################################
resource "aws_route_table" "private_rt" {
  count  = 2
  vpc_id = aws_vpc.web_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.web_nat_gw[count.index].id
  }

  tags = {
    Name = "${var.project}-private-rt-${count.index + 1}"
  }
}

# Associate each private subnet with its own route table
resource "aws_route_table_association" "private_rt_assoc" {
  count          = 2
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private_rt[count.index].id
}
