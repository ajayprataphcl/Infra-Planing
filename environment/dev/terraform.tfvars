rgs = {
  rg1 = {
    name     = "bhopalrg"
    location = "East Asia"
  }
}
stgs = {
  stg1 = {
    name                     = "bhopalstg12525"
    resource_group_name      = "bhopalrg"
    location                 = "East Asia"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
}
containers = {
  container1 = {
    name                  = "mukesh"
    storage_account_id    = "stg1"
    container_access_type = "private"
  }
}

vnets = {
  vnet1 = {
    name                = "vijay"
    resource_group_name = "bhopalrg"
    location            = "East Asia"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "vijay2"
    resource_group_name = "bhopalrg"
    location            = "East Asia"
    address_space       = ["10.0.0.0/16"]
  }
}
subnets = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "bhopalrg"
    virtual_network_name = "vijay"
    address_prefixes     = ["10.0.1.0/24"]

  }
  subnet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "bhopalrg"
    virtual_network_name = "vijay"
    address_prefixes     = ["10.0.2.0/24"]

  }
  subnet3 = {
    name                 = "fonteng-subnet3"
    resource_group_name  = "bhopalrg"
    virtual_network_name = "vijay2"
    address_prefixes     = ["10.0.3.0/24"]

  }
  subnet4 = {
    name                 = "backend-subnet4"
    resource_group_name  = "bhopalrg"
    virtual_network_name = "vijay2"
    address_prefixes     = ["10.0.4.0/24"]

  }

}
nsgs = {
  nsg1 = {
    name                = "fontend_subnet_nsg"
    resource_group_name = "bhopalrg"
    location            = "East Asia"
    security_rules = {
      rules1 = {
        name                       = "fontend123"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
  nsg2 = {
    name                = "backend_subnet_nsg"
    resource_group_name = "bhopalrg"
    location            = "East Asia"
    security_rules = {
      rules2 = {
        name                       = "backend123"
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

    }
  }
}
associations = {
  association1 = {
    subnet_id                 = "subnet1"
    network_security_group_id = "nsg1"
  }

  association2 = {
    subnet_id                 = "subnet2"
    network_security_group_id = "nsg2"
  }
}
pips = {
  pip1 = {
    name                = "frontend_pip"
    resource_group_name = "bhopalrg"
    location            = "East Asia"
    allocation_method   = "Static"
  }

  pip2 = {
    name                = "backend_pip"
    resource_group_name = "bhopalrg"
    location            = "East Asia"
    allocation_method   = "Static"
  }
}
nics = {
  nic1 = {
    name                = "frontend_nic"
    location            = "East Asia"
    resource_group_name = "bhopalrg"
    ip_configurations = {
      ip_configuration1 = {
        name                          = "internal"
        subnet_id                     = "subnet1"
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = "pip1"
      }
    }
  }

  nic2 = {
    name                = "backend_nic"
    location            = "East Asia"
    resource_group_name = "bhopalrg"
    ip_configurations = {
      ip_configuration2 = {
        name                          = "internal2"
        subnet_id                     = "subnet2"
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = "pip2"
      }

    }
  }

}
vms = {
  vm1 = {
    name                            = "frontend_vm1"
    location                        = "East Asia"
    resource_group_name             = "bhopalrg"
    network_interface_ids           = "nic1"
    vm_size                         = "Standard_D2s_v3"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    os_disk_name                    = "myosdisk"
    caching                         = "ReadWrite"
    create_option                   = "FromImage"
    managed_disk_type               = "Standard_LRS"
    computer_name                   = "hostname"
    admin_username                  = "testadmin"
    admin_password                  = "Password1234!"
    disable_password_authentication = false
    environment                     = "dev"

  }

  vm2 = {
    name                            = "backend_vm1"
    location                        = "East Asia"
    resource_group_name             = "bhopalrg"
    network_interface_ids           = "nic2"
    vm_size                         = "Standard_D2s_v3"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
    os_disk_name                    = "myosdisk1"
    caching                         = "ReadWrite"
    create_option                   = "FromImage"
    managed_disk_type               = "Standard_LRS"
    computer_name                   = "hostname"
    admin_username                  = "testadmin"
    admin_password                  = "Password1234!"
    disable_password_authentication = false
    environment                     = "dev"
  }
}