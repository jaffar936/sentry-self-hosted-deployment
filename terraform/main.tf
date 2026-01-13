module "sentry_ec2" {
  source = "./modules/ec2"

  vpc_id           = var.vpc_id
  subnet   = var.subnet
  instance_type    = var.instance_type
  key_name         = var.key_name
  allowed_ssh_cidr = var.allowed_ssh_cidr
}
