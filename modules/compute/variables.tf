variable "vpc_id" {
  description = "VPC ID where app will run"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the app instance"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the app instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type for the app instance"
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "Port the app listens on"
  type        = number
  default     = 80
}

variable "user_data" {
  description = "User data script to bootstrap the instance"
  type        = string
  default     = ""
}
