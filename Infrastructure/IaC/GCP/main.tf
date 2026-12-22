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

