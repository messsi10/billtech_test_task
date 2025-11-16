module "eks_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  version = "5.0.0" # Use the latest stable version

  name = "my-example-vpc"
  cidr = var.vpc_cidr
  azs  = var.availability_zones 

  enable_nat_gateway = false  # Changed from true to false - you're creating NAT manually
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Environment = "Dev"
    Project     = "TerraformExample"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id = module.eks_vpc.vpc_id
  cidr_block = var.public_subnets_cidr[0]
  availability_zone = var.availability_zones[0]
  map_public_ip_on_launch = true
  tags = {
    Name = "Public Subnet"
    }
}



resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnets_cidr)
  vpc_id = module.eks_vpc.vpc_id
  cidr_block = var.private_subnets_cidr[count.index]
  availability_zone = var.availability_zones[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "Private Subnet"
    }
}

resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = module.eks_vpc.vpc_id
  tags = {
    Name = "Internet Gateway"
    }
}

resource "aws_eip" "eip-nat"{
    domain = "vpc"
}

resource "aws_nat_gateway" "nat-gw" {
    allocation_id = aws_eip.eip-nat.id
    subnet_id = aws_subnet.public_subnet.id
}

resource "aws_route_table" "public" {
      vpc_id = module.eks_vpc.vpc_id
      route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.internet_gateway.id
      }
}
resource "aws_route_table" "private" {
      vpc_id = module.eks_vpc.vpc_id
      route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_nat_gateway.nat-gw.id
      }
}

resource "aws_route_table_association" "private" {
    count = length(aws_subnet.private_subnet)
    subnet_id = aws_subnet.private_subnet[count.index].id
    route_table_id = aws_route_table.private.id
  
}

resource "aws_route_table_association" "public" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public.id
  
}