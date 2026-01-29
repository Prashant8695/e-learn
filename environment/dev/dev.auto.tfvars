rgs = {
  elearn-rg = {
    name     = "elearn-rg"
    location = "japaneast"
    tags = {
      environment = "dev"
      project     = "elearn"
    }
  }
}

vnet = {
  vnet1 = {
    name                = "elearn-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "japaneast"
    resource_group_name = "elearn-rg"
    tags = {
      environment = "dev"
      project     = "elearn"
    }
  }
}

subnet = {
  subnet1 = {
    name                 = "ui-subnet"
    resource_group_name  = "elearn-rg"
    virtual_network_name = "elearn-vnet"
    address_prefixes     = ["10.0.1.0/24"]
    tags = {
      environment = "dev"
      project     = "elearn"
    }
  }
  subnet2 = {
    name                 = "api-subnet"
    resource_group_name  = "elearn-rg"
    virtual_network_name = "elearn-vnet"
    address_prefixes     = ["10.0.2.0/24"]
    tags = {
      environment = "dev"
      project     = "elearn"
    }
  }
}

pip = {
  pip1 = {
    name                = "ui-pip"
    location            = "japaneast"
    resource_group_name = "elearn-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  pip2 = {
    name                = "api-pip"
    location            = "japaneast"
    resource_group_name = "elearn-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nic = {
  nic1 = {
    pipid                         = "pip1"
    subnetid                      = "subnet1"
    name                          = "uinic"
    resource_group_name           = "elearn-rg"
    location                      = "japaneast"
    ip_name                       = "uiip"
    private_ip_address_allocation = "Dynamic"
  }
  nic2 = {
    pipid                         = "pip2"
    subnetid                      = "subnet2"
    name                          = "apinic"
    resource_group_name           = "elearn-rg"
    location                      = "japaneast"
    ip_name                       = "apiip"
    private_ip_address_allocation = "Dynamic"
  }
}
