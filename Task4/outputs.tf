output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.network.vpc_id
}

output "k8s_subnet_id" {
  description = "ID of the subnet for Kubernetes nodes"
  value       = module.network.k8s_subnet_id
}

output "services_subnet_id" {
  description = "ID of the subnet for services / VMs"
  value       = module.network.services_subnet_id
}

output "kubernetes_cluster_id" {
  description = "ID of the managed Kubernetes cluster"
  value       = module.kubernetes.cluster_id
}

output "kubernetes_endpoint" {
  description = "Kubernetes API endpoint"
  value       = module.kubernetes.endpoint
}

output "kubeconfig" {
  description = "Kubeconfig for the created cluster (sensitive)"
  value       = module.kubernetes.kubeconfig
  sensitive   = true
}