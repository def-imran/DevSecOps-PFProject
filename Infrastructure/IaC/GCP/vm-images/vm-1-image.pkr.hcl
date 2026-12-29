packer {
  required_plugins {
    googlecompute = {
      version = ">= 1.1.1"
      source  = "github.com/hashicorp/googlecompute"
    }
  }
}

variable "project_id"{
    type = string
    default = "devsecops-pfproject"
}

variable "zone"{
    type = string
    default = "europe-west4-a"
}

variable "network_name" {
    type    = string
    default = "net-01"
}

variable "private_subnet_name" {
    type    = string
    default = "subnet-01"
}

source "googlecompute" "ubuntu"{
    network = var.network_name
    subnetwork = var.private_subnet_name
    project_id = var.project_id
    source_image_family = "ubuntu-2404-lts-amd64"
    source_image_project_id = ["ubuntu-os-cloud"] 
    zone = var.zone
    machine_type = "e2-medium"
    ssh_username = "packer"
    image_name = "gatling-custom-image"
    image_description = "Ubuntu 24.04 LTS image for running Gatling load tests."
}

build{
    sources = ["source.googlecompute.ubuntu"]
    provisioner "shell" {
        inline = [
            "sudo apt-get update",
            "sudo DEBIAN_FRONTEND=noninteractive apt-get install -y openjdk-21-jdk git maven",
            "java -version",
            "git --version",
            "mvn -version"
        ]
    }
}
