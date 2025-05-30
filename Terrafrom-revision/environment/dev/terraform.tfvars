prg = {
  rg1 = {
    name     = "dv-rg"
    location = "central india"
  }
}

pstg = {
  stg1 = {
    name                     = "dvstgchandu"
    location                 = "central india"
    resource_group_name      = "dv-rg"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

pvnet = {
  vnet1 = {
    name                = "dv-vnet"
    location            = "central india"
    resource_group_name = "dv-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

psubnet = {
  snet1 = {
    name                 = "dv-snet"
    resource_group_name  = "dv-rg"
    virtual_network_name = "dv-vnet"
    address_prefixes     = ["10.0.0.0/27"]
  }
}

ppip = {
  pip1 = {
    name                = "dv-pip"
    location            = "central india"
    resource_group_name = "dv-rg"
    allocation_method   = "Static"
  }
}

pnic = {
  nic1 = {
    name                = "dv-nic"
    location            = "central india"
    resource_group_name = "dv-rg"
    subnet = "snet1"
    pip = "pip1"

    # ip_configuration {
    ip_name                       = "ip-config-name"
    private_ip_address_allocation = "Dynamic"
  }
}

pvm = {
  vm1 = {
    name                            = "dv-vm"
    location                        = "central india"
    resource_group_name             = "dv-rg"
    size                            = "Standard_F2"
    admin_username                  = "msyadav"
    admin_password                  = "password@123"
    disable_password_authentication = "false"
    nic = "nic1"

    # os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    # }

    # source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
# }

pnsg = {
  nsg1 = {
    name                = "dv-nsg"
    location            = "central india"
    resource_group_name = "dv-rg"
  }
}