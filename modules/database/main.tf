# Security group for DB – only app SG can connect
resource "aws_security_group" "db_sg" {
  name        = "project2-db-sg"
  description = "Allow DB access from app SG"
  vpc_id      = var.vpc_id

  ingress {
    description     = "App to DB"
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = "tcp"
    security_groups = [var.app_sg_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "project2-db-sg"
  }
}

# Subnet group for RDS (must be in private subnets)
resource "aws_db_subnet_group" "this" {
  name       = "project2-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "project2-db-subnet-group"
  }
}

# RDS instance
resource "aws_db_instance" "this" {
  identifier              = "project2-db"
  allocated_storage       = 20
  engine                  = var.engine
  engine_version          = var.engine_version
  instance_class          = "db.t3.micro"
  username                = var.username
  password                = var.password
  port                    = var.db_port
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [aws_security_group.db_sg.id]
  skip_final_snapshot     = true
  publicly_accessible     = false

  tags = {
    Name = "project2-db"
  }
}