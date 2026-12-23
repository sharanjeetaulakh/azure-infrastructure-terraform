resource "azurerm_resource_group" "resource_group" {
  for_each = var.rgs
  name     = each.value
  location = each.value
}