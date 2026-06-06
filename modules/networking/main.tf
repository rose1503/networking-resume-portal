// This module creates the main VPC for the project.
resource "aws_vpc" "vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"

  tags = {
    Name       = "rp-vpc-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}

// Subnet
resource "aws_subnet" "sub1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.1.0/20"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name       = "rp-public-subnet-1a-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}
resource "aws_subnet" "sub2" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.2.0/20"
  availability_zone = "us-east-1b"

  tags = {
    Name       = "rp-public-subnet-1b-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}
resource "aws_subnet" "sub3" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.3.0/20"
  availability_zone = "us-east-1a"

  tags = {
    Name       = "rp-private-subnet-1-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}
resource "aws_subnet" "sub4" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.4.0/20"
  availability_zone = "us-east-1b"

  tags = {
    Name       = "rp-private-subnet-2-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}
// Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name       = "rp-igw-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}

// Elastic IP for NAT Gateway
resource "aws_eip" "nat" {
  domain = "vpc"
}
// NAT Gateway
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.sub1.id

  tags = {
    Name       = "rp-nat-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.igw]
}

// Route Table for public subnets
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name       = "rp-public-rt-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}
// Route Table for private subnets
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
  tags = {
    Name       = "rp-private-rt-dev"
    project    = "ResumePortal"
    env        = "dev"
    team       = "cloud"
    managed_by = "terraform"
  }
}
// Associate public subnets with public route table
resource "aws_route_table_association" "public_sub1" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.sub1.id
}
resource "aws_route_table_association" "public_sub2" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.sub2.id
}
// Associate private subnets with private route table
resource "aws_route_table_association" "private_sub3" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.sub3.id
}
resource "aws_route_table_association" "private_sub4" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.sub4.id
}
