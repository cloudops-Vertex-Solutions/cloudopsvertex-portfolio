resource "google_compute_instance" "private_vm" {
  name         = "${var.environment}-private-vm"
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["iap-ssh"]

  boot_disk {
    initialize_params {
      image = "projects/ubuntu-os-cloud/global/images/family/ubuntu-2404-lts-amd64"
      size  = var.boot_disk_size_gb
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.private.id
    # No access_config block: the VM receives no external IPv4 address.
  }

  service_account {
    email  = google_service_account.vm.email
    scopes = ["cloud-platform"]
  }

  metadata = {
    enable-oslogin = "TRUE"
  }

  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  labels = merge(var.labels, {
    environment = var.environment
  })

  description = "Private Ubuntu workload VM managed by Terraform"

  depends_on = [
    google_project_iam_member.logging_writer,
    google_project_iam_member.monitoring_writer
  ]
}
