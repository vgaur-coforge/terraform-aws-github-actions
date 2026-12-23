variable "aws_region" { type = string; default = "ap-south-1" }
variable "project" { type = string; default = "demo" }
variable "instance_type" { type = string; default = "t3.micro" }
variable "public_key" { type = string; sensitive = true }
