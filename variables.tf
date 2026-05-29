variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "eastus"
}

variable "name_prefix" {
  description = "Prefix used for naming resources."
  type        = string
  default     = "aksdemo"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
  default     = "aks-rg"
}

variable "vnet_address_space" {
  description = "Address space for the AKS virtual network."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_address_prefix" {
  description = "Address prefix for the AKS subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "ssh_public_key" {
  description = "Public SSH key for AKS Linux nodes."
  type        = string
}

variable "default_node_pool" {
  description = "Default AKS node pool configuration."
  type = object({
    name             = string
    vm_size          = string
    node_count       = number
    max_count        = number
    min_count        = number
    enable_auto_scaling = bool
  })
  default = {
    name               = "agentpool"
    vm_size            = "Standard_DS2_v2"
    node_count         = 3
    max_count          = 5
    min_count          = 1
    enable_auto_scaling = true
  }
}

variable "additional_node_pools" {
  description = "Additional AKS node pools."
  type = list(object({
    name             = string
    vm_size          = string
    node_count       = number
    max_count        = number
    min_count        = number
    enable_auto_scaling = bool
  }))
  default = [
    {
      name               = "userpool"
      vm_size            = "Standard_DS2_v2"
      node_count         = 2
      max_count          = 3
      min_count          = 1
      enable_auto_scaling = true
    }
  ]
}
