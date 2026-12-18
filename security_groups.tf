resource "aws_security_group" "public_sg_name" {
  name = var.aws_sg_1
  vpc_id = aws_vpc.name.id

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port = 22
    to_port = 22
    protocol = "tcp"
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port = 0
    to_port = 9999
    protocol = "tcp"
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "private_sg_name" {
  name = var.aws_sg_2
  vpc_id = aws_vpc.name.id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_groups = [aws_security_group.public_sg_name.id]
  }

  ingress {
    security_groups = [aws_security_group.public_sg_name.id]
    from_port = 0
    to_port = 9999
    protocol = "tcp"
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}
