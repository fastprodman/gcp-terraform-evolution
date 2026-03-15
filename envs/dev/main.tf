module "network" {
  source = "../../modules/google_compute_network"

  network_name = "terraform-network"
}

module "static_ip" {
  source = "../../modules/google_compute_address"
}

module "vm" {
  source = "../../modules/google_compute_instance"

  vm_name = "terraform-instance"
  network_name = module.network.network_name
  vm_ip_address = module.static_ip.ip_address
}