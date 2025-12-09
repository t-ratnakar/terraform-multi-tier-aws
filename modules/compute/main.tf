resource "aws_security_group" "app_sg" {
  name        = "project2-app-sg"
  description = "Allow HTTP from internet to app"
  vpc_id      = var.vpc_id

  # Allow HTTP from anywhere (for demo)
  ingress {
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "project2-app-sg"
  }
}

resource "aws_instance" "app" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.app_sg.id]

  user_data = base64encode(var.user_data)

  tags = {
    Name = "project2-app-instance"
  }
}
