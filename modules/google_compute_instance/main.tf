resource "google_compute_instance" "vm_instance" {
    name = var.vm_name
    machine_type = "e2_micro"

    boot_disk {
      initialize_params {
        image = "cos-cloud/cos-stable"
      }
    }

    network_interface {
      network = var.network_name
      access_config {}
    }
}