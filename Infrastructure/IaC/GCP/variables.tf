variable "bucket_name" {
  description = "Name of the Google Cloud Storage bucket."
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
