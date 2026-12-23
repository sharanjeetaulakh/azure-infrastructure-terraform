
module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git"
  rgs    = var.rgs
}

module "vnet" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_vnet"
  vnets      = var.vnets
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_subnet"
  subnets    = var.subnets
}

module "nsg" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg"
  nsgs       = var.nsgs
}
module "nsg_association" {
  depends_on       = [module.subnet, module.nsg]
  source           = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nsg_asso"
  nsg_associations = var.nsg_associations
}

module "public_ip" {
  depends_on = [module.rg]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_pip"
  public_ips = var.public_ips
}

module "nat_gateway" {
  depends_on   = [module.rg]
  source       = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_gateway"
  nat_gateways = var.nat_gateways
}

# module "nat_association" {
#   depends_on = [
#     module.nat_gateway,
#     module.public_ip,
#     module.subnet
#   ]

#   source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_association"

#   nat_public_ip_associations = var.nat_public_ip_associations

#   nat_subnet_associations = var.nat_subnet_associations
# }

module "nic" {
  depends_on = [module.subnet, module.public_ip]
  source     = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nic"
  nics       = var.nics
}
