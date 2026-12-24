
rgs = {
  dev = {
    name     = "rg-nextops-dev-001"
    location = "Central India"
  }
}

vnets = {
  vnet01 = {
    name                = "vnet-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet01 = {
    name                 = "snet-web-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.1.0/24"]
  }

  subnet02 = {
    name                 = "snet-app-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.2.0/24"]
  }

  subnet03 = {
    name                 = "snet-db-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.3.0/24"]
  }
}

nsgs = {
  nsg01 = {
    name                = "nsg-web-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
  }

  nsg02 = {
    name                = "nsg-app-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
  }
}

public_ips = {
  # NAT Gateway Public IP
  pip01 = {
    name                = "pip-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

  # VM Public IP
  pip02 = {
    name                = "pip-nextops-vm-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nat_gateways = {
  nat01 = {
    name                = "nat-nextops-dev-01"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-001"
    sku_name            = "Standard"
  }
}

nsg_associations = {
  association01 = {
    subnet_name          = "snet-web-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    nsg_name             = "nsg-web-dev-01"
  }

  association02 = {
    subnet_name          = "snet-app-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
    nsg_name             = "nsg-app-dev-01"
  }
}

nat_public_ip_associations = {
  association01 = {
    nat_gateway_name    = "nat-nextops-dev-01"
    public_ip_name      = "pip-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-001"
  }
}

nat_subnet_associations = {
  association01 = {
    subnet_name          = "snet-web-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    nat_gateway_name     = "nat-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
  }

  association02 = {
    subnet_name          = "snet-app-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    nat_gateway_name     = "nat-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-001"
  }
}
nics = {
  nic01 = {
    name                          = "nic-nextops-dev-01"
    location                      = "Central India"
    resource_group_name           = "rg-nextops-dev-001"
    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"

    subnet_name          = "snet-app-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"

    # VM Public IP
    public_ip_name = "pip-nextops-vm-dev-01"
  }
}
vms-linux = {
  vm01 = {
    name                = "vm-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-001"
    location            = "Central India"
    size                = "Standard_D2s_v5"

    admin_username = "azureadmin"

    nic_name = "nic-nextops-dev-01"

    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

