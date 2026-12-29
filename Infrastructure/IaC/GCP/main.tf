terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.12.0"
    }
  }
}

provider "google" {
  project = "devsecops-pfproject"
  region  = var.region
  zone    = var.zone
}

resource "google_compute_network" "vpc_network" {
  name                    = var.network_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "private_container_subnet" {
  name          = var.private_subnet_name
  ip_cidr_range = "10.0.1.0/24"

  secondary_ip_range {
    range_name    = "secondary-gke-range"
    ip_cidr_range = "10.1.0.0/16"
  }

  region  = var.region
  network = google_compute_network.vpc_network.id
}

resource "google_compute_firewall" "rules" {
  name        = "my-firewall-rule"
  network     = "default"
  description = "Creates firewall rule targeting tagged instances"

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web"]
}

resource "google_artifact_registry_repository" "ar-docker" {
  location      = var.region
  repository_id = var.docker_repository_name
  description   = "Repository for Docker images"
  format        = "DOCKER"
}

resource "google_compute_instance" "vm-gatling" {
  name         = var.vm_name
  machine_type = "e2-medium"

  boot_disk {
    initialize_params {
      image = "projects/devsecops-pfproject/global/images/gatling-custom-image"
      size  = 20
    }
  }

  network_interface {
    network    = google_compute_network.vpc_network.id
    subnetwork = google_compute_subnetwork.private_container_subnet.id
  }
}


resource "google_container_cluster" "gke" {
  name               = var.cluster_name
  location           = var.zone
  network            = google_compute_network.vpc_network.id
  subnetwork         = google_compute_subnetwork.private_container_subnet.id
  initial_node_count = 1

  node_config {
    machine_type = "e2-medium"

    labels = {
      role = "webshop"
    }
  }
}
