output "project_id" {
  description = "GCP project ID"
  value       = var.project_id
}

output "vpc_name" {
  description = "Created VPC network"
  value       = google_compute_network.vpc.name
}

output "subnet_name" {
  description = "Created private subnet"
  value       = google_compute_subnetwork.private.name
}

output "vm_name" {
  description = "Private Compute Engine VM name"
  value       = google_compute_instance.private_vm.name
}

output "vm_private_ip" {
  description = "Private IP address of the VM"
  value       = google_compute_instance.private_vm.network_interface[0].network_ip
}

output "vm_service_account" {
  description = "Dedicated workload service account"
  value       = google_service_account.vm.email
}

output "cloud_nat_name" {
  description = "Cloud NAT name"
  value       = google_compute_router_nat.nat.name
}
