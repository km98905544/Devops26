// Internet Gateway
resource "aws_internet_gateway" "terraform_test_internet_gateway" {
  vpc_id = aws_vpc.terraform_test_vpc.id

  tags = {
    Name = "terraform_test_internet_gateway"
  }
}

// VPC
//resource "aws_vpc" "terraform_test_vpc" {
//cidr_block           = var.vpc_cidr
//enable_dns_hostnames = true
//enable_dns_support   = true

//tags = {
//Name = var.vpc_tag_name
//}

//lifecycle {
//create_before_destroy = true
//}
//}


/////////   VPC is removed from the code.  - Author - Kiran More

// Private Route Table
resource "aws_route_table" "terraform_private_rt" {
  vpc_id = aws_vpc.terraform_test_vpc.id

  tags = {
    Name = "terraform_private_route_table"
  }
}

// Public Route Table
resource "aws_route_table" "terraform_public_rt" {
  vpc_id = aws_vpc.terraform_test_vpc.id

  tags = {
    Name = "terraform_public_route_table"
  }
}

// Public Route
resource "aws_route" "terraform_test_route" {
  route_table_id         = aws_route_table.terraform_public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.terraform_test_internet_gateway.id
}

// Security Group
resource "aws_security_group" "terraform_test_sg1" {
  name        = "terraform_test_sg1"
  description = "Security group for public instances"
  vpc_id      = aws_vpc.terraform_test_vpc.id
}

// Ingress Rule (Incoming Traffic)
resource "aws_security_group_rule" "ingress_all" {
  type              = "ingress"
  from_port         = 0
  to_port           = 65535
  protocol          = "-1"
  cidr_blocks       = [var.access_ip]
  security_group_id = aws_security_group.terraform_test_sg.id
}

// Egress Rule (Outgoing Traffic)
//resource "aws_security_group_rule" "egress_all" {
//  type              = "egress"
//  from_port         = 0
//  to_port           = 65535
//  protocol          = "-1"
//  cidr_blocks       = ["0.0.0.0/0"]
//  security_group_id = aws_security_group.terraform_test_sg.id
//}

// Get Available Availability Zones
data "aws_availability_zones" "available" {}

// Public Subnet
resource "aws_subnet" "terraform_public_test_subnet" {
  vpc_id                  = aws_vpc.terraform_test_vpc.id
  cidr_block              = var.public_cidrs[0]
  map_public_ip_on_launch = true
  availability_zone       = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "terraform_public_test_subnet"
  }
}

// Private Subnet
resource "aws_subnet" "terraform_private_test_subnet" {
  vpc_id                  = aws_vpc.terraform_test_vpc.id
  cidr_block              = var.private_cidrs[0]
  map_public_ip_on_launch = false
  availability_zone       = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "terraform_private_test_subnet"
  }
}

// Public Subnet Route Table Association
resource "aws_route_table_association" "terraform_public_subnet_association" {
  subnet_id      = aws_subnet.terraform_public_test_subnet.id
  route_table_id = aws_route_table.terraform_public_rt.id
}

// Private Subnet Route Table Association
resource "aws_route_table_association" "terraform_private_subnet_association" {
  subnet_id      = aws_subnet.terraform_private_test_subnet.id
  route_table_id = aws_route_table.terraform_private_rt.id
}
