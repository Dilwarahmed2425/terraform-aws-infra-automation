module "vpc" {

  source = "./modules/vpc"

  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone  = "ap-south-1a"

}
module "iam" {

  source = "./modules/iam"
}

module "security_group" {

  source = "./modules/security_group"

  vpc_id = module.vpc.vpc_id
}

module "ec2" {

  source = "./modules/ec2"

  subnet_id            = module.vpc.public_subnet_id
  security_group_id    = module.security_group.security_group_id
  iam_instance_profile = module.iam.instance_profile_name
  instance_type        = "t2.micro"
}
