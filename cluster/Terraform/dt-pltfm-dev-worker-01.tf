# This code is compatible with Terraform 4.25.0 and versions that are backwards compatible to 4.25.0.
# For information about validating this Terraform code, see https://developer.hashicorp.com/terraform/tutorials/gcp-get-started/google-cloud-platform-build#format-and-validate-the-configuration

resource "google_compute_instance" "dt-pltfm-dev-worker-01" {
  attached_disk {
    device_name = "disk-20250721-174651"
    mode        = "READ_WRITE"
  }

  boot_disk {
    auto_delete = true
    device_name = "dt-pltfm-dev-worker-01"

    initialize_params {
      image = "projects/debian-cloud/global/images/debian-12-bookworm-v20250709"
      size  = 20
      type  = "pd-standard"
    }

    mode = "READ_WRITE"
  }

  can_ip_forward      = false
  deletion_protection = false
  enable_display      = false
  hostname            = "dt-pltfm-dev-worker-01.dockerknight.com"

  labels = {
    goog-ec-src = "vm_add-tf"
  }

  machine_type = "e2-standard-4"
  name         = "dt-pltfm-dev-worker-01"

  network_interface {
    access_config {
      network_tier = "PREMIUM"
    }

    ipv6_access_config {
      external_ipv6_prefix_length = "0"
      network_tier                = "PREMIUM"
    }

    network_ip  = "10.0.0.21"
    queue_count = 0
    stack_type  = "IPV4_IPV6"
    subnetwork  = "projects/sunlit-webbing-466216-p0/regions/us-central1/subnetworks/data-platform-internal"
  }

  scheduling {
    automatic_restart   = false
    on_host_maintenance = "TERMINATE"
    preemptible         = false
    provisioning_model  = "SPOT"
  }

  service_account {
    email  = "504181524981-compute@developer.gserviceaccount.com"
    scopes = ["https://www.googleapis.com/auth/devstorage.read_only", "https://www.googleapis.com/auth/logging.write", "https://www.googleapis.com/auth/monitoring.write", "https://www.googleapis.com/auth/service.management.readonly", "https://www.googleapis.com/auth/servicecontrol", "https://www.googleapis.com/auth/trace.append"]
  }

  shielded_instance_config {
    enable_integrity_monitoring = true
    enable_secure_boot          = false
    enable_vtpm                 = true
  }

  tags = ["data-platform-dev"]
  zone = "us-central1-a"
}
