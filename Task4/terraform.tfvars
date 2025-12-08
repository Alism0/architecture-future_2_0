environment              = "dev"

cloud_id                 = "your-cloud-id"
folder_id                = "your-folder-id"
zone                     = "ru-central1-a"

service_account_key_file = "/path/to/your/service-account-key.json"

vpc_cidr                 = "10.0.0.0/16"
k8s_subnet_cidr          = "10.0.0.0/24"
services_subnet_cidr     = "10.0.1.0/24"
availability_zones       = ["ru-central1-a"]

k8s_service_account_id   = ""