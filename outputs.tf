# Outputs del Resource Group
output "resource_group_name" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.aks_rg.name
}

output "resource_group_location" {
  description = "Ubicación del grupo de recursos"
  value       = azurerm_resource_group.aks_rg.location
}

# Outputs de IP Pública
output "public_ip_address" {
  description = "Dirección IP pública del AKS"
  value       = azurerm_public_ip.aks_public_ip.ip_address
}

output "public_ip_fqdn" {
  description = "FQDN de la IP pública"
  value       = azurerm_public_ip.aks_public_ip.fqdn
}

# Outputs del Cluster AKS
output "cluster_id" {
  description = "ID del cluster AKS"
  value       = azurerm_kubernetes_cluster.aks_cluster.id
}

output "cluster_fqdn" {
  description = "FQDN del cluster AKS"
  value       = azurerm_kubernetes_cluster.aks_cluster.fqdn
}

output "cluster_endpoint" {
  description = "Endpoint del API server"
  value       = azurerm_kubernetes_cluster.aks_cluster.kube_config.0.host
}

output "cluster_ca_certificate" {
  description = "Certificado CA del cluster"
  value       = azurerm_kubernetes_cluster.aks_cluster.kube_config.0.cluster_ca_certificate
}

output "kube_config" {
  description = "Configuración completa de kubectl"
  value       = azurerm_kubernetes_cluster.aks_cluster.kube_config_raw
  sensitive   = true
}