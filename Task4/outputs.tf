# Network Outputs
output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.network.vpc_id
}

output "k8s_subnet_id" {
  description = "ID of Kubernetes subnet"
  value       = module.network.k8s_subnet_id
}

output "services_subnet_id" {
  description = "ID of services subnet"
  value       = module.network.services_subnet_id
}

output "nat_gateway_ip" {
  description = "Public IP of NAT Gateway"
  value       = module.network.nat_gateway_ip
}

# Compute Outputs

output "vm_private_ip" {
  description = "Private IP of VM"
  value       = module.compute.vm_private_ip
  sensitive   = true
}

# Kubernetes Outputs
output "k8s_cluster_endpoint" {
  description = "Kubernetes API endpoint"
  value       = module.kubernetes.cluster_endpoint
}

output "k8s_cluster_ca_certificate" {
  description = "Kubernetes cluster CA certificate"
  value       = module.kubernetes.cluster_ca_certificate
  sensitive   = true
}

output "k8s_cluster_token" {
  description = "Kubernetes cluster admin token"
  value       = module.kubernetes.cluster_token
  sensitive   = true
}

# Security Outputs
output "bastion_security_group_id" {
  description = "ID of bastion security group"
  value       = yandex_vpc_security_group.bastion_sg.id
}

output "k8s_security_group_id" {
  description = "ID of Kubernetes security group"
  value       = yandex_vpc_security_group.k8s_sg.id
}

# Combined endpoints for applications
output "application_endpoints" {
  description = "Application endpoints for different services"
  value = {
    kubernetes_api  = module.kubernetes.cluster_endpoint
  }
  sensitive = true
}