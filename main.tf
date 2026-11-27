module "network" {
  source="git::https://github.com/Raviks450/terraform-gcp-modules.git//modules/network?ref=main"

  vpc_name    = var.vpc_name
  subnet_name = var.subnet_name
  subnet_cidr = var.subnet_cidr
  
}
module "compute" {
  source = "git::https://github.com/Raviks450/terraform-gcp-modules.git//modules/compute?ref=main"

  vm_name      = var.vm_name
  machine_type = var.machine_type
  subnet_id    = module.network.subnet_id
}
