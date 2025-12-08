terraform {
  required_version = ">= 1.5.0"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.95.0"
    }
  }
}

provider "yandex" {
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  zone                     = var.zone
  service_account_key_file = var.service_account_key_file
}

# Network Module
module "network" {
  source = "./modules/network"
  
  vpc_name           = "future2-vpc-${var.environment}"
  vpc_cidr           = var.vpc_cidr
  k8s_subnet_cidr    = var.k8s_subnet_cidr
  services_subnet_cidr = var.services_subnet_cidr
  availability_zones = var.availability_zones
  enable_nat_gateway = true
}

# Compute Module (VMs)
module "compute" {
  source = "./modules/compute"
  
  environment         = var.environment
  vpc_id              = module.network.vpc_id
  subnet_id           = module.network.services_subnet_id
    
  vm_instance_config = {
    cpu         = 2
    memory      = 4
    disk_size   = 50
  }
}

# Kubernetes Module
module "kubernetes" {
  source = "./modules/kubernetes"
  
  environment           = var.environment
  vpc_id                = module.network.vpc_id
  k8s_subnet_id         = module.network.k8s_subnet_id
  service_account_id    = var.k8s_service_account_id
  
  cluster_config = {
    version        = "1.26"
    cpu            = 8
    memory         = 16
    disk_size      = 128
    disk_type      = "network-ssd"
    min_node_count = 3
    max_node_count = 10
    auto_scale     = true
  }
  
  node_groups = {
    "default" = {
      cpu         = 4
      memory      = 8
      disk_size   = 64
      node_count  = 3
    }
    "data-processing" = {
      cpu         = 8
      memory      = 32
      disk_size   = 256
      node_count  = 2
    }
  }
}
