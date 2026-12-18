variable "aws_instance_name" {
  default = "public_instance_ec2"
  type = string
}

variable "aws_sg_1" {
  default = "public_sg"
  type = string
}

variable "aws_sg_2" {
  default = "private_sg"
  type = string
}

variable "aws_vpc_1" {
  default = "my_private_vpc"
  type = string
}

variable "aws_subnet_1" {
  default = "my_public_subnet"
  type = string
}

variable "aws_subnet_4" {
  default = "my_public_subnet_01"
  type = string
}

variable "aws_subnet_2" {
  default = "my_private_subnet"
  type = string
}

variable "aws_subnet_3" {
  default = "my_private_subnet_01"
  type = string
}

variable "my_igw" {
  default = "my_public_igw"
  type = string
}

variable "my_public_routetable" {
  default = "my_public_routetable"
  type = string
}

variable "my_private_routetable" {
  default = "my_private_routetable"
  type = string
}

variable "public_ec2" {
  default = "bastionhost"
  type = string
}

variable "private_ec2" {
  default = "private_server"
  type = string
}

variable "ec2_instance_type" {
  description = "EC2 instance type for instances"
  type        = string
  default     = "t3.micro"
}

variable "rds_subnet_grp" {
  default = "rds_subnet_grp"
  type = string
  description = "Two subnets associated to group"
}

variable "db_secret_name" {
  description = "Name of the AWS Secrets Manager secret storing RDS credentials"
  type        = string
  default     = "rds/mysql/master-credentials"
}

variable "db_name" {
  description = "Initial database name for RDS MySQL"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username for RDS MySQL"
  type        = string
  default     = "admin"
}

variable "db_instance_class" {
  description = "RDS instance class (medium instance type)"
  type        = string
  default     = "db.t3.medium"
}


