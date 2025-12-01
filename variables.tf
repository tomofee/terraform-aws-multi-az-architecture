variable "project" {
  default = "multi-az-demo"
}

variable "region" {
  default = "ap-northeast-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_a" { default = "10.0.1.0/24" }
variable "public_subnet_c" { default = "10.0.3.0/24" }

variable "private_subnet_a" { default = "10.0.2.0/24" }
variable "private_subnet_c" { default = "10.0.4.0/24" }

variable "db_subnet_a" { default = "10.0.5.0/24" }
variable "db_subnet_c" { default = "10.0.6.0/24" }

variable "alb_port" {
  default = 80
}

variable "instance_type" {
  default = "t3.micro"
}

variable "db_password" {
  description = "Database password stored in SSM"
  type        = string
}

variable "db_instance_type" {
  default = "db.t3.micro"
}
