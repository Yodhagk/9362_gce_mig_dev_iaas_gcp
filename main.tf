# Configure the Google Cloud provider
terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

# Create a GCP virtual machine instance
resource "google_compute_instance" "default" {
  name         = "terraform-instance"
  machine_type = var.instance_machine_type
  zone         = "${var.gcp_region}-a"

  # Define the boot disk
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  # Define the network interface
  network_interface {
    network = "default"

    access_config {
      # This block is required to assign an external IP
    }
  }

  # Add a startup script to run commands when the instance starts
  metadata_startup_script = "#!/bin/bash\necho 'Hello from a startup script!' > /tmp/startup.txt"
}

# Output the IP address of the created instance
output "instance_ip" {
  value = google_compute_instance.default.network_interface[0].access_config[0].nat_ip
}