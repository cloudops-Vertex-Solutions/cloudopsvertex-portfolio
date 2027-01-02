resource "google_service_account" "vm" {
  account_id   = "${var.environment}-workload-sa"
  display_name = "CloudOpsVertex VM Workload Identity"
  description  = "Dedicated identity for the private Compute Engine VM"
}

resource "google_project_iam_member" "logging_writer" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.vm.email}"
}

resource "google_project_iam_member" "monitoring_writer" {
  project = var.project_id
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.vm.email}"
}
