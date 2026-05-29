resource "azurerm_kubernetes_cluster" "aks_cluster" {
  name                = "${var.name_prefix}-aks"
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.dns_prefix

  default_node_pool {
    name                = var.default_node_pool.name
    vm_size             = var.default_node_pool.vm_size
    node_count          = var.default_node_pool.node_count
    max_count           = var.default_node_pool.max_count
    min_count           = var.default_node_pool.min_count
    enable_auto_scaling = var.default_node_pool.enable_auto_scaling
    vnet_subnet_id      = var.subnet_id
    os_type             = "Linux"
    type                = "VirtualMachineScaleSets"
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    network_policy    = "azure"
    dns_service_ip    = "10.2.0.10"
    service_cidr      = "10.2.0.0/24"
    docker_bridge_cidr = "172.17.0.1/16"
  }

  linux_profile {
    admin_username = "azureuser"

    ssh_key {
      key_data = var.ssh_public_key
    }
  }

  role_based_access_control {
    enabled = true
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "additional" {
  for_each = { for pool in var.additional_node_pools : pool.name => pool }

  name                = each.value.name
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks_cluster.id
  vm_size             = each.value.vm_size
  node_count          = each.value.node_count
  max_count           = each.value.max_count
  min_count           = each.value.min_count
  enable_auto_scaling = each.value.enable_auto_scaling
  vnet_subnet_id      = var.subnet_id
  os_type             = "Linux"
  type                = "VirtualMachineScaleSets"
}
