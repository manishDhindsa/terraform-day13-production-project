resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "${var.environment}-terraform-mdhindsa-vpc"
  }
}

resource "aws_internet_gateway" "my_gateway" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "${var.environment}-terraform-mdhindsa-gateway"
  }
}

resource "aws_route_table" "my_route_table" {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_gateway.id
  }

  tags = {
    Name = "${var.environment}-terraform-mdhindsa-route_table"
  }
}

resource "aws_subnet" "my_subnet_public" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.subnet_public_01
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.environment}-terraform-mdhindsa-subnet_public"
  }
}

resource "aws_subnet" "my_subnet_private" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.subnet_private_01
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.environment}-terraform-mdhindsa-subnet_private"
  }
}

resource "aws_route_table_association" "my_association" {
  subnet_id      = aws_subnet.my_subnet_public.id
  route_table_id = aws_route_table.my_route_table.id

}
