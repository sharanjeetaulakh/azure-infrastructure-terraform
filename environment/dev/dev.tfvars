rgs = {
  dev = {
    name     = "rg-nextops-dev-01"
    location = "Central India"
  }
}

vnets = {
  vnet01 = {
    name                = "vnet-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-01"
    address_space       = ["10.0.0.0/16"]
  }
  
}
