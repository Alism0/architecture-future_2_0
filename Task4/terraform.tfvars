# Environment
environment             = ""

# Cloud Configuration
cloud_id                = "b1gxxxxxxxxxxxxxxxx"
folder_id               = "b1gxxxxxxxxxxxxxxxx"
zone                    = "ru-central1-a"

# Credentials
access_key              = "YCAJxxxxxxxxxxxxxxxxxxxx"
secret_key              = "YCPMxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"

# Network Configuration
vpc_cidr                = "10.0.0.0/16"
k8s_subnet_cidr         = "10.0.1.0/24"
services_subnet_cidr    = "10.0.2.0/24"
availability_zones      = ["ru-central1-a", "ru-central1-b", "ru-central1-c"]

# Kubernetes Configuration
k8s_service_account_id  = "ajexxxxxxxxxxxxxxxx"

# Tags
tags = {
  Project               = "Future2.0"
  ManagedBy             = "Terraform"
  Environment           = "production"
  CostCenter            = "IT-Infrastructure"
  Owner                 = "Platform-Team"
}