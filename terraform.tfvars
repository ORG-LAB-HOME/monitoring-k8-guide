# Configuración general del proyecto
resource_group_name = "rg-monitoring-k8-eastus"
location           = "East US"
environment        = "Development"
project_name       = "Monitoring-K8"

# Configuración del cluster AKS
cluster_name = "aks-monitoring-k8-cluster"
dns_prefix   = "aksmonitoringk8"
node_count   = 2
vm_size      = "Standard_D2_v2"

# Configuración de IP pública
public_ip_name       = "pip-aks-monitoring-k8"
public_ip_allocation = "Static"
public_ip_sku        = "Standard"

# Tags adicionales
common_tags = {
  CreatedBy   = "Terraform"
  Owner       = "Monitoring-Team"
  CostCenter  = "Training"
  Purpose     = "Learning-Project"
}