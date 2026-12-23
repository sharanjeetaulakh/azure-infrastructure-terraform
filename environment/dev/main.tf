module "rg" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-resource-group.git"
  rgs    = var.rgs
}

module "vnet" {
  depends_on = [module.rg]
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-vnet.git"
  vnets = var.vnets
}


module "subnet" {
  depends_on = [module.vnet]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
}

module "nsg" {
  source = "../../modules/azurerm_nsg"
  nsgs   = var.nsgs
}

module "nsg_association" {
  depends_on = [module.subnet, module.nsg]
  source     = "../../modules/azurerm_nsg_association"

  nsg_associations = var.nsg_associations
}

module "public_ip" {
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
}

module "nat_gateway" {
  source       = "../../modules/azurerm_nat_gateway"
  nat_gateways = var.nat_gateways
}

module "nat_association" {
  depends_on = [module.nat_gateway, module.public_ip, module.subnet]
  source     = "../../modules/azurerm_nat_association"

  nat_associations = var.nat_associations
}

module "nic" {
  depends_on = [module.subnet]
  source     = "../../modules/azurerm_nic"
  nics       = var.nics
}
