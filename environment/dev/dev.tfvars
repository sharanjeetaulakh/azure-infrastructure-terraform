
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

subnets = {
  subnet01 = {
    name                 = "snet-web-dev-01"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.1.0/24"]
  }

  subnet02 = {
    name                 = "snet-app-dev-01"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.2.0/24"]
  }

  subnet03 = {
    name                 = "snet-db-dev-01"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.3.0/24"]
  }
}

nsgs = {
  nsg01 = {
    name                = "nsg-web-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-01"
  }

  nsg02 = {
    name                = "nsg-app-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-01"
  }
}

nsg_associations = {
  association01 = {
    subnet_id                 = "snet-web-dev-01"
    network_security_group_id = "nsg-web-dev-01"
  }

  association02 = {
    subnet_id                 = "snet-app-dev-01"
    network_security_group_id = "nsg-app-dev-01"
  }
}

public_ips = {
  pip01 = {
    name                = "pip-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-01"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nat_gateways = {
  nat01 = {
    name                = "nat-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-01"
    sku_name            = "Standard"
  }
}
module "nat_association" {
  depends_on = [
    module.nat_gateway,
    module.public_ip,
    module.subnet
  ]

  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-networking.git//modules/azurerm_nat_association"

  nat_public_ip_associations = {
    association01 = {
      nat_gateway_id       = module.nat_gateway.nat_gateway_ids["nat01"]
      public_ip_address_id = module.public_ip.public_ip_ids["pip01"]
    }
  }

  nat_subnet_associations = {
    association02 = {
      nat_gateway_id = module.nat_gateway.nat_gateway_ids["nat01"]
      subnet_id      = module.subnet.subnet_ids["subnet01"]
    }

    association03 = {
      nat_gateway_id = module.nat_gateway.nat_gateway_ids["nat01"]
      subnet_id      = module.subnet.subnet_ids["subnet02"]
    }
  }
}
nics = {
  nic01 = {
    name                = "nic-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-01"
    ip_configuration = {
      name                          = "ipconfig01"
      subnet_name                   = "snet-web-dev-01"
      private_ip_address_allocation = "Dynamic"
      public_ip_name                = "pip-nextops-dev-01"
    }
  }
}
