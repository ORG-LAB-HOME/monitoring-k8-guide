# Variables de configuración general
variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
  default     = "rg-monitoring-k8-eastus"
}

variable "location" {
  description = "Ubicación de Azure para los recursos"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "Entorno de deployment"
  type        = string
  default     = "Development"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "Monitoring-K8"
}

# Variables específicas para AKS
variable "cluster_name" {
  description = "Nombre del cluster AKS"
  type        = string
  default     = "aks-monitoring-k8-cluster"
}

variable "dns_prefix" {
  description = "Prefijo DNS para el cluster AKS"
  type        = string
  default     = "aksmonitoringk8"
}

variable "node_count" {
  description = "Número de nodos en el node pool por defecto"
  type        = number
  default     = 2
}

variable "vm_size" {
  description = "Tamaño de VM para los nodos"
  type        = string
  default     = "Standard_D2_v2"
}

# Variables para IP pública
variable "public_ip_name" {
  description = "Nombre de la IP pública para AKS"
  type        = string
  default     = "pip-aks-monitoring-k8"
}

variable "public_ip_allocation" {
  description = "Método de asignación para la IP pública"
  type        = string
  default     = "Static"
}

variable "public_ip_sku" {
  description = "SKU para la IP pública"
  type        = string
  default     = "Standard"
}

# Tags comunes
variable "common_tags" {
  description = "Tags comunes para todos los recursos"
  type        = map(string)
  default = {
    CreatedBy = "Terraform"
  }
}