rgs = {
  rg1 = {
    name     = "rg-tcs-dev"
    location = "central india"
  }
rg2 = {
    name     = "rg-tcs-prod"
    location = "central india"
  }
  rg3 = {
    name     = "rg-yogender"
    location = "central india"
  }
  rg4  ={
    name = "test-hcl"
    location = "central india"
  }
}

Vnets = {
  vnet1 = {
    name                = "vnet-tcs-dev"
    location            = "central india"
    resource_group_name = "rg-tcs-dev"
    address_space       = ["10.0.0.0/16"]
  }
}

snets = {
  subnet1 = {
    name                 = "frontend-subnet-dev"
    resource_group_name  = "rg-tcs-dev"
    virtual_network_name = "vnet-tcs-dev"
    address_prefixes     = ["10.0.0.0/24"]
  }
  subnet2 = {
    name                 = "backend-subnet-dev"
    resource_group_name  = "rg-tcs-dev"
    virtual_network_name = "vnet-tcs-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-tcs-dev"
    virtual_network_name = "vnet-tcs-dev"
    address_prefixes     = ["10.0.2.0/26"]
  }
}


pip = {
    public1= {
        name                = "acceptanceTestPublicIp1"
  resource_group_name = "rg-tcs-dev"
  location            = "central india"
  allocation_method   = "Static"
    }
}

bastion = {
    azurebastion1 = {
        name                = "Bastiontcsdev"
  location            = "central india"
  resource_group_name = "rg-tcs-dev"

  ip_configuration={
    name                 = "azurebastionpublic"
    subnet_id            = "/subscriptions/c0eab75a-5a30-4d55-9077-89cde0cf30fb/resourceGroups/rg-tcs-dev/providers/Microsoft.Network/virtualNetworks/vnet-tcs-dev/subnets/AzureBastionSubnet"
    public_id = "/subscriptions/c0eab75a-5a30-4d55-9077-89cde0cf30fb/resourceGroups/rg-tcs-dev/providers/Microsoft.Network/publicIPAddresses/acceptanceTestPublicIp1"
  }
    }
}

