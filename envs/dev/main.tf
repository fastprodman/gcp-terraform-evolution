module "my_app" {
  source = "../../modules/google_compute_network"

  network_name = "terraform-network"
}