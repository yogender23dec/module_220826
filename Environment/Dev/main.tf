module "resource_group" {
  source = "../../Modules/Azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
    depends_on = [module.resource_group]
    source = "../../Modules/Azurerm_virtual_network"
    Vnets = var.Vnets
}

module "Subnet" {
    depends_on = [ module.virtual_network ]
    source = "../../Modules/Azurerm_subnet"
    snets = var.snets
}

module "public_ip" {
    depends_on = [module.Subnet]
    source = "../../Modules/Azurerm_public_Ip"
    pip = var.pip
}

# module "AzureBastion" {
#     depends_on = [module.public_ip, module.Subnet]
#     source = "../../Modules/Azurerm_Bastion"
#     bastion = var.bastion
# } 