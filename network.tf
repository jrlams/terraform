
resource "google_compute_network" "main_network" {
  name                    = "main-network"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "main_subnetwork" {
  name          = var.subnetwork_name
  network       = google_compute_network.main_network.id
  ip_cidr_range = var.cidr_range
}

resource "google_compute_router" "main_router" {
  name    = var.router_name
  network = google_compute_network.main_network.id
  region  = var.region
}

resource "google_compute_router_nat" "main_router_nat" {
  name                               = var.router_nat_name
  router                             = google_compute_router.main_router.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
  
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "allow-ssh"
  network = google_compute_network.main_network.id

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [var.cidr_range]  
}

resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = google_compute_network.main_network.id

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = [var.cidr_range]  
}


resource "google_compute_global_address" "private_ip" {
  name          = "private-ip"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = google_compute_network.main_network.id
  
}

resource "google_service_networking_connection" "private_vpc_connection" {
  network                 = google_compute_network.main_network.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.private_ip.name]
}

