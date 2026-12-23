variable "project" { type = string }
variable "subnet_id" { type = string }
variable "vpc_id" { type = string }
variable "instance_type" { type = string }
variable "public_key" { type = string; sensitive = true }
data "aws_ami" "al2023" {
  most_recent = true
  owners = ["amazon"]
  filter { name = "name"; values = ["al2023-ami-2023.*-x86_64"] }
  filter { name = "virtualization-type"; values = ["hvm"] }
}
resource "aws_key_pair" "this" {
  key_name_prefix = "${var.project}-"
  public_key = var.public_key
}
resource "aws_security_group" "this" {
  name_prefix = "${var.project}-ec2-"
  vpc_id = var.vpc_id
  egress { from_port = 0; to_port = 0; protocol = "-1"; cidr_blocks = ["0.0.0.0/0"] }
  tags = { Name = "${var.project}-ec2-sg" }
}
resource "aws_instance" "this" {
  ami = data.aws_ami.al2023.id
  instance_type = var.instance_type
  subnet_id = var.subnet_id
  vpc_security_group_ids = [aws_security_group.this.id]
  key_name = aws_key_pair.this.key_name
  metadata_options { http_tokens = "required" }
  root_block_device { encrypted = true }
  tags = { Name = "${var.project}-ec2" }
}
output "instance_id" { value = aws_instance.this.id }
output "public_ip" { value = aws_instance.this.public_ip }
