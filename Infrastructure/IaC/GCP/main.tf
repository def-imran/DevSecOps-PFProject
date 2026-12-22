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


