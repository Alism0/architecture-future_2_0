variable "environment" {
  description = "Deployment environment name (used in resource names)"
  type        = string
  default     = "dev"
}

variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "zone" {
  description = "Default zone for resources"
  type        = string
  default     = "ru-central1-a"
}

variable "service_account_key_file" {
  description = "Path to Yandex Cloud service account key JSON file"
  type        = string
  sensitive   = true
}

variable "vpc_cidr" {
  description = "CIDR for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "k8s_subnet_cidr" {
  description = "CIDR for Kubernetes subnet"
  type        = string
  default     = "10.0.0.0/24"
}

variable "services_subnet_cidr" {
  description = "CIDR for services/bastion subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zones" {
  description = "List of availability zones to create subnets in"
  type        = list(string)
  default     = ["ru-central1-a"]
}