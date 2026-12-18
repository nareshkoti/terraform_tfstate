# Generate a cryptographically random password
resource "random_password" "db_password" {
  length           = 20
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

# Create the secret container in AWS Secrets Manager
resource "aws_secretsmanager_secret" "rds_credentials" {
  name                    = var.db_secret_name
  description             = "Master credentials and connection metadata for RDS MySQL"
  recovery_window_in_days = 0

  tags = {
    Name = "rds-mysql-credentials"
  }
}

# Store the generated password & connection details in Secrets Manager
resource "aws_secretsmanager_secret_version" "rds_credentials" {
  secret_id = aws_secretsmanager_secret.rds_credentials.id
  secret_string = jsonencode({
    username = var.db_username
    password = random_password.db_password.result
    engine   = "mysql"
    host     = aws_db_instance.mysql.address
    port     = aws_db_instance.mysql.port
    dbname   = var.db_name
  })
}



# Security Group allowing MySQL (port 3306) access strictly within the VPC CIDR
resource "aws_security_group" "rds_mysql" {
  name        = "rds-mysql-sg"
  description = "Allow inbound MySQL traffic from within the VPC"
  vpc_id      = aws_vpc.name.id

  ingress {
    description = "MySQL access from VPC CIDR"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [aws_subnet.private_name.cidr_block, aws_subnet.private_name_1.cidr_block]
  }

  egress {
    description = "Allow outbound traffic within VPC"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-mysql-sg"
  }
}

resource "aws_db_subnet_group" "subnetgrp" {
  subnet_ids = [aws_subnet.private_name.id, aws_subnet.private_name_1.id]
  name = var.rds_subnet_grp
  tags = {
    Name = var.rds_subnet_grp
  }
}

resource "aws_db_instance" "mysql" {
  identifier            = "mysql-primary-db"
  engine                = "mysql"
  engine_version        = "8.0"
  instance_class        = var.db_instance_class
  allocated_storage     = 20
  max_allocated_storage = 100
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name  = var.db_name
  username = var.db_username
  password = random_password.db_password.result

  db_subnet_group_name   = aws_db_subnet_group.subnetgrp.name
  vpc_security_group_ids = [aws_security_group.rds_mysql.id]

  # Enable synchronous standby replica in a secondary Availability Zone
  multi_az            = true
  publicly_accessible = false

  backup_retention_period = 7
  skip_final_snapshot     = true

  tags = {
    Name = "mysql-multi-az-db"
  }
}


