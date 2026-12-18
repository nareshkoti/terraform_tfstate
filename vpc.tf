resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = {
    Name = var.aws_vpc_1
    environment="dev"
  }

}

resource "aws_subnet" "public_name" {
  vpc_id = aws_vpc.name.id
  availability_zone = "us-east-1a"
  cidr_block = "10.0.0.0/26"
  map_public_ip_on_launch = true
  tags = {
    Name=var.aws_subnet_1
  }
}

resource "aws_subnet" "public_name_1" {
  vpc_id = aws_vpc.name.id
  availability_zone = "us-east-1b"
  cidr_block = "10.0.0.64/26"
  map_public_ip_on_launch = true
  tags = {
    Name=var.aws_subnet_4
  }
}

resource "aws_subnet" "private_name" {
  vpc_id = aws_vpc.name.id
  availability_zone = "us-east-1b"
  cidr_block = "10.0.0.128/26"
  tags = {
    Name=var.aws_subnet_2
  }
}

resource "aws_subnet" "private_name_1" {
  vpc_id = aws_vpc.name.id
  availability_zone = "us-east-1a"
  cidr_block = "10.0.0.192/26"
  tags = {
    Name=var.aws_subnet_3
  }
}

resource "aws_internet_gateway" "name" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name=var.my_igw
  }
}

resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name=var.my_private_routetable
  }

}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name=var.my_public_routetable
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.name.id
  }


}

resource "aws_route_table_association" "private" {
  route_table_id = aws_route_table.private_route_table.id
  subnet_id = aws_subnet.private_name.id
}

resource "aws_route_table_association" "private_1" {
  route_table_id = aws_route_table.private_route_table.id
  subnet_id = aws_subnet.private_name_1.id
}

resource "aws_route_table_association" "public" {
  route_table_id = aws_route_table.public_route_table.id
  subnet_id = aws_subnet.public_name.id
}

resource "aws_route_table_association" "public_1" {
  route_table_id = aws_route_table.public_route_table.id
  subnet_id = aws_subnet.public_name_1.id
}



