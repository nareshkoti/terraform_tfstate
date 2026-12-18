# 1. Security Group for the EC2 Instance Connect Endpoint
resource "aws_security_group" "eice_sg" {
  name        = "ec2-instance-connect-endpoint-sg"
  description = "Security group for EC2 Instance Connect Endpoint"
  vpc_id      = aws_vpc.name.id

  # Must allow outbound SSH (port 22) to your private EC2 instances
  egress {
    description = "Allow outbound SSH to private subnets"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [aws_subnet.private_name.cidr_block, aws_subnet.private_name_1.cidr_block]
  }

  tags = {
    Name = "eice-sg"
  }
}

# 2. EC2 Instance Connect Endpoint (placed in one private subnet)
resource "aws_ec2_instance_connect_endpoint" "ec2_connect" {
  subnet_id          = aws_subnet.private_name.id
  security_group_ids = [aws_security_group.eice_sg.id]
  preserve_client_ip = false

  tags = {
    Name = "ec2-instance-connect-endpoint"
  }
}


resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.name.id
  service_name      = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"

  # Automatically adds a route to S3 in your private route table
  route_table_ids = [aws_route_table.private_route_table.id]

  tags = {
    Name = "s3-gateway-endpoint"
  }
}
