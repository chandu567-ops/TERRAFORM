output "cluster_name" {
  description = "AKS cluster name."
  value       = azurerm_kubernetes_cluster.aks_cluster.name
}

output "cluster_id" {
  description = "AKS cluster resource ID."
  value       = azurerm_kubernetes_cluster.aks_cluster.id
}

output "kube_admin_config_raw" {
  description = "Raw admin kubeconfig for the AKS cluster."
  value       = azurerm_kubernetes_cluster.aks_cluster.kube_admin_config_raw
  sensitive   = true
}

output "fqdn" {
  description = "Fully qualified domain name for the AKS cluster."
  value       = azurerm_kubernetes_cluster.aks_cluster.fqdn
}
