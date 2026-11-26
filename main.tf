module "network" {
  source="./Network"

  vpc_name    = var.vpc_name
  subnet_name = var.subnet_name
  subnet_cidr = var.subnet_cidr
  
}
module "compute" {
  source = "./Compute"

  vm_name      = var.vm_name
  machine_type = var.machine_type
  subnet_id    = module.network.subnet_id
}