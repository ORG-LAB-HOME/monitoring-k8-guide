# Resource Group
resource "azurerm_resource_group" "aks_rg" {
  name     = var.resource_group_name
  location = var.location

  tags = merge(var.common_tags, {
    Environment = var.environment
    Project     = var.project_name
  })
}

# IP Pública para AKS
resource "azurerm_public_ip" "aks_public_ip" {
  name                = var.public_ip_name
  resource_group_name = azurerm_resource_group.aks_rg.name
  location            = azurerm_resource_group.aks_rg.location
  allocation_method   = var.public_ip_allocation
  sku                 = var.public_ip_sku

  tags = merge(var.common_tags, {
    Environment = var.environment
    Project     = var.project_name
  })
}

# Cluster AKS
resource "azurerm_kubernetes_cluster" "aks_cluster" {
  name                = var.cluster_name
  location            = azurerm_resource_group.aks_rg.location
  resource_group_name = azurerm_resource_group.aks_rg.name
  dns_prefix          = var.dns_prefix

  # Node Pool por defecto
  default_node_pool {
    name       = "default"
    node_count = var.node_count
    vm_size    = var.vm_size
  }

  # Identidad gestionada del sistema
  identity {
    type = "SystemAssigned"
  }

  tags = merge(var.common_tags, {
    Environment = var.environment
    Project     = var.project_name
  })
}