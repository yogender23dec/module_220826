variable "pip" {}

resource "azurerm_public_ip" "public_Ip_block" {
    for_each = var.pip
  name                = "acceptanceTestPublicIp1"
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method

}