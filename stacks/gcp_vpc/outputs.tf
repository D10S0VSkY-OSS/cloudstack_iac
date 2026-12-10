output "network" {
  description = "VPC network name."
  value       = google_compute_network.vpc.name
}

output "subnet" {
  description = "Subnet name and range."
  value       = "${google_compute_subnetwork.subnet.name} (${google_compute_subnetwork.subnet.ip_cidr_range})"
}
