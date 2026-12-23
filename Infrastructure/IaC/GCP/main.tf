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

resource "google_artifact_registry_repository" "ar-docker" {
  location      = var.region
  repository_id = var.docker_repository_name
  description   = "Repository for Docker images"
  format        = "DOCKER"
}

resource "google_compute_instance" "vm-gatling"{
  name = var.vm_name
  machine_type = "e2-medium"

  boot_disk {
    initialize_params {
      image = "projects/devsecops-pfproject/global/images/gatling-custom-image"
      size = 20
    }
  }

  network_interface {
    network = "default"
  }
}


