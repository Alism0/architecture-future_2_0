# Global Variables
variable "environment" {
  description = "Environment name (prod, stage, dev)"
  type        = string
  validation {
    condition     = contains(["prod", "stage", "dev"], var.environment)
    error_message = "Environment must be one of: prod, stage, dev."
  }
}

variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
  sensitive   = true
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
  sensitive   = true
}

variable "zone" {
  description = "Default zone for resources"
  type        = string
  default     = "ru-central1-a"
}

variable "access_key" {
  description = "Yandex Cloud access key"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Yandex Cloud secret key"
  type        = string
  sensitive   = true
}

# Network Variables
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "k8s_subnet_cidr" {
  description = "CIDR block for Kubernetes subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "services_subnet_cidr" {
  description = "CIDR block for services subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["ru-central1-a", "ru-central1-b", "ru-central1-c"]
}

# Kubernetes Variables
variable "k8s_service_account_id" {
  description = "Service account ID for Kubernetes"
  type        = string
}

variable "service_account_key_file" {
  description = "Path to service account key file"
  type        = string
  default     = "service-account-key.json"
}

# Tags
variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default = {
    Project     = "Future 2.0"
    ManagedBy   = "Terraform"
    Environment = ""
  }
}
