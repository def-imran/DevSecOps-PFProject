variable "docker_repository_name" {
  description = "Artifact Registry repository for Docker images."
  type        = string
}

variable "vm_repository_name" {
  description = "Artifact Registry repository for exported VM image files."
  type        = string
}

variable "region" {
  description = "Default region for the Google Cloud provider."
  type        = string
}

variable "zone" {
  description = "Default zone within the selected Google Cloud region."
  type        = string
}

variable "vm_name" {
  description = "Name of the virtual machine."
  type        = string
}

variable "cluster_name" {
  description = "Name of the cluster."
  type        = string
}

variable "network_name" {
  description = "Name of the VPC network."
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet within the VPC network."
  type        = string
}
