provider "azurerm" {

 features {}
   subscription_id = "924a9ee7-efa0-4c58-829f-33ed3329fe2f"
}

resource "azurerm_resource_group" "rg" {

  name     = "rg-tensor-vms"

  location = "East US"

}

resource "azurerm_virtual_network" "vnet" {

  name                = "tensor-vnet"

  address_space       = ["10.0.0.0/16"]

  location            = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

}

resource "azurerm_subnet" "subnet1" {

  name                 = "subnet1"

  resource_group_name  = azurerm_resource_group.rg.name

  virtual_network_name = azurerm_virtual_network.vnet.name

  address_prefixes     = ["10.0.1.0/24"]

}

resource "azurerm_subnet" "subnet2" {

  name                 = "subnet2"

  resource_group_name  = azurerm_resource_group.rg.name

  virtual_network_name = azurerm_virtual_network.vnet.name

  address_prefixes     = ["10.0.2.0/24"]

}

resource "azurerm_network_interface" "nic1" {

  name                = "nic1"

  location            = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name                          = "internal"

    subnet_id                     = azurerm_subnet.subnet1.id

    private_ip_address_allocation = "Dynamic"

  }

}

resource "azurerm_network_interface" "nic2" {

  name                = "nic2"

  location            = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name                          = "internal"

    subnet_id                     = azurerm_subnet.subnet2.id

    private_ip_address_allocation = "Dynamic"

  }

}

resource "azurerm_windows_virtual_machine" "vm1" {

  name                = "vm-subnet1"

  resource_group_name = azurerm_resource_group.rg.name

  location            = azurerm_resource_group.rg.location

  size                = "Standard_F1s"

  admin_username      = "adminuser"

  admin_password      = "P@ssword1234!"

  network_interface_ids = [azurerm_network_interface.nic1.id]

  os_disk {

    caching              = "ReadWrite"

    storage_account_type = "Standard_LRS"

  }

  source_image_reference {

    publisher = "MicrosoftWindowsServer"

    offer     = "WindowsServer"

    sku       = "2019-Datacenter"

    version   = "latest"

  }

}

resource "azurerm_windows_virtual_machine" "vm2" {

  name                = "vm-subnet2"

  resource_group_name = azurerm_resource_group.rg.name

  location            = azurerm_resource_group.rg.location

  size                = "Standard_F1s"

  admin_username      = "adminuser"

  admin_password      = "P@ssword1234!"

  network_interface_ids = [azurerm_network_interface.nic2.id]

  os_disk {

    caching              = "ReadWrite"

    storage_account_type = "Standard_LRS"

  }

  source_image_reference {

    publisher = "MicrosoftWindowsServer"

    offer     = "WindowsServer"

    sku       = "2019-Datacenter"

    version   = "latest"

  }

}
 