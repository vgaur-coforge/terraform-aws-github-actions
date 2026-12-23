module "vpc" {
  source = "./modules/vpc"
  project = var.project
}
module "ec2" {
  source = "./modules/ec2"
  project = var.project
  subnet_id = module.vpc.public_subnet_id
  vpc_id = module.vpc.vpc_id
  instance_type = var.instance_type
  public_key = var.public_key
}
