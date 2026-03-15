module "network" {
  source = "../../modules/google_compute_network"

  network_name = "terraform-network"
}

module "vm" {
  source = "../../modules/google_compute_instance"

  vm_name = "terraform-instance"
  network_name = module.network.network_name
}