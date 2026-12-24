

module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git//modules/azurerm_resource_group"

  rgs = var.rgs
}

module "vnet" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_vnet?ref=main"

  depends_on = [module.rg]
  vnets      = var.vnets
}

module "subnet" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_subnet?ref=main"

  depends_on = [module.vnet]
  subnets    = var.subnets
}

module "nsg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg?ref=main"

  depends_on = [module.rg]
  nsgs       = var.nsgs
}

module "nsg_association" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg_asso?ref=main"

  depends_on = [
    module.subnet,
    module.nsg
  ]

  nsg_associations = {
    association01 = {
      subnet_id = data.azurerm_subnet.subnet["association01"].id

      network_security_group_id = data.azurerm_network_security_group.nsg["association01"].id
    }

    association02 = {
      subnet_id = data.azurerm_subnet.subnet["association02"].id

      network_security_group_id = data.azurerm_network_security_group.nsg["association02"].id
    }
  }
}
module "public_ip" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_pip?ref=main"

  depends_on = [module.rg]

  public_ips = var.public_ips
}
module "nat_gateway" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_gateway?ref=main"

  depends_on = [module.rg]
  nat_gateways = var.nat_gateways
}


module "nat_association" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_association?ref=main"

  depends_on = [
    module.nat_gateway,
    module.public_ip,
    module.subnet
  ]

  nat_public_ip_associations = var.nat_public_ip_associations

  nat_subnet_associations = var.nat_subnet_associations
}

module "nic" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nic?ref=main"

  depends_on = [
    module.subnet,
    module.public_ip
  ]

  nics = {
    nic01 = {
      name                          = var.nics["nic01"].name
      location                      = var.nics["nic01"].location
      resource_group_name           = var.nics["nic01"].resource_group_name
      ip_configuration_name         = var.nics["nic01"].ip_configuration_name
      private_ip_address_allocation = var.nics["nic01"].private_ip_address_allocation

      subnet_id = data.azurerm_subnet.nic_subnet["nic01"].id

      public_ip_address_id = data.azurerm_public_ip.nic_pip["nic01"].id
    }
  }
}
module "linux_vm" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-linux-vm.git//modules?ref=main"

  depends_on = [module.nic]

  vms-linux            = var.vms-linux
  admin_password_linux = var.admin_password_linux
}