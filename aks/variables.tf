variable "name_prefix" {
  description = "Prefix used for AKS resource names."
  type        = string
}

variable "location" {
  description = "Azure region for AKS resources."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for AKS resources."
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS cluster."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to attach AKS node pools to."
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for Linux node access."
  type        = string
}

variable "default_node_pool" {
  description = "Configuration for the default AKS node pool."
  type = object({
    name               = string
    vm_size            = string
    node_count         = number
    max_count          = number
    min_count          = number
    enable_auto_scaling = bool
  })
}

variable "additional_node_pools" {
  description = "Additional AKS node pools."
  type = list(object({
    name               = string
    vm_size            = string
    node_count         = number
    max_count          = number
    min_count          = number
    enable_auto_scaling = bool
  }))
  default = []
}
