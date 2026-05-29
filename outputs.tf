output "resource_group_name" {
  description = "The name of the resource group."
  value       = azurerm_resource_group.aks_rg.name
}

output "aks_cluster_name" {
  description = "The name of the AKS cluster."
  value       = module.aks.cluster_name
}

output "aks_cluster_id" {
  description = "The resource ID of the AKS cluster."
  value       = module.aks.cluster_id
}

output "kube_admin_config_raw" {
  description = "Raw kubeconfig for AKS admin access."
  value       = module.aks.kube_admin_config_raw
  sensitive   = true
}
