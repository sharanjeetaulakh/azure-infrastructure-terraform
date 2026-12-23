# NSG subnet lookup
data "azurerm_subnet" "subnet" {
  for_each = var.nsg_associations

  depends_on = [module.subnet]

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

# NSG lookup
data "azurerm_network_security_group" "nsg" {
  for_each = var.nsg_associations

  depends_on = [module.nsg]

  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}

# NAT Gateway lookup
data "azurerm_nat_gateway" "nat" {
  for_each = var.nat_public_ip_associations

  depends_on = [module.nat_gateway]

  name                = each.value.nat_gateway_name
  resource_group_name = each.value.resource_group_name
}

# Public IP lookup
data "azurerm_public_ip" "pip" {
  for_each = var.nat_public_ip_associations

  depends_on = [module.public_ip]

  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}

# NAT subnet lookup
data "azurerm_subnet" "nat_subnet_asso" {
  for_each = var.nat_subnet_associations

  depends_on = [module.subnet]

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

# NAT Gateway subnet lookup
data "azurerm_nat_gateway" "subnet_nat" {
  for_each = var.nat_subnet_associations

  depends_on = [module.nat_gateway]

  name                = each.value.nat_gateway_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "nic_subnet" {
  for_each = var.nics

  depends_on = [module.subnet]

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}