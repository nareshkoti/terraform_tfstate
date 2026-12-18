resource "aws_instance" "public_ec2" {

  ami = data.aws_ami.amazon_linux_2023.id
  associate_public_ip_address = true
  instance_type = var.ec2_instance_type
  subnet_id = aws_subnet.public_name.id
  vpc_security_group_ids = [aws_security_group.public_sg_name.id]

  tags = {
    Name=var.public_ec2
    environment="dev"
  }


}

resource "aws_instance" "private_ec2" {

  ami = data.aws_ami.amazon_linux_2023.id
  associate_public_ip_address = false
  instance_type = var.ec2_instance_type
  subnet_id = aws_subnet.private_name.id
  vpc_security_group_ids = [aws_security_group.private_sg_name.id]

  tags = {
    Name=var.private_ec2
    environment="dev"
  }


}
