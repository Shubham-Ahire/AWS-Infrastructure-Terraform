variable "aws_region" {
  default = "us-east-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  default = "Test VPC"
}

variable "public_subnet_1" {
  default = "10.0.0.0/24"
}

variable "public_subnet_2" {
  default = "10.0.1.0/24"
}

variable "az1" {
  default = "us-east-1a"
}

variable "az2" {
  default = "us-east-1b"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "ami_id" {
  default = "ami-0b6d9d3d33ba97d99"
}

variable "alb_name" {
  default = "myalb"
}

variable "target_group_name" {
  default = "my-tg"
}