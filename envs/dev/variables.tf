variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "azs" {
  type = list(string)
}

variable "ami_id" {
  description = "AMI for app EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type for app EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "db_engine" {
  description = "DB engine (mysql, postgres, etc.)"
  type        = string
  default     = "mysql"
}

variable "db_engine_version" {
  description = "DB engine version"
  type        = string
  default     = "8.0"
}

variable "db_username" {
  description = "Master DB username"
  type        = string
}

variable "db_password" {
  description = "Master DB password"
  type        = string
}
