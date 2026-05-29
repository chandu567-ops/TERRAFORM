location = "eastus"
name_prefix = "aksdemo"
resource_group_name = "aks-rg"
vnet_address_space = "10.0.0.0/16"
subnet_address_prefix = "10.0.1.0/24"
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC...your-key-here"

default_node_pool = {
  name               = "agentpool"
  vm_size            = "Standard_DS2_v2"
  node_count         = 2
  max_count          = 4
  min_count          = 1
  enable_auto_scaling = true
}

additional_node_pools = [
  {
    name               = "userpool"
    vm_size            = "Standard_DS2_v2"
    node_count         = 2
    max_count          = 3
    min_count          = 1
    enable_auto_scaling = true
  }
]
