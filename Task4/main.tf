terraform {
  required_version = ">= 1.5.0"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.95.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.11.0"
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
  
  vpc_name           = "medfin-vpc-${var.environment}"
  vpc_cidr           = var.vpc_cidr
  k8s_subnet_cidr    = var.k8s_subnet_cidr
  services_subnet_cidr = var.services_subnet_cidr
  db_subnet_cidr     = var.db_subnet_cidr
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
  
  environment        = var.environment
  vpc_id            = module.network.vpc_id
  k8s_subnet_id     = module.network.k8s_subnet_id
  service_account_id = var.k8s_service_account_id
  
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

# Security Groups
resource "yandex_vpc_security_group" "bastion_sg" {
  name        = "bastion-security-group-${var.environment}"
  network_id  = module.network.vpc_id
  
  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = var.bastion_allowed_cidrs
  }
  
  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "k8s_sg" {
  name        = "k8s-security-group-${var.environment}"
  network_id  = module.network.vpc_id
  
  ingress {
    protocol       = "TCP"
    port           = 30000
    to_port        = 32767
    v4_cidr_blocks = ["10.0.0.0/16"]
  }
  
  ingress {
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}