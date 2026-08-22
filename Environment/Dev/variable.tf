variable "rgs" {}
variable "Vnets" {}
variable "snets" {}
variable "pip" {}
variable "bastion" {
    type = map(object({
    name                = string
    location            = string
    resource_group_name = string

    ip_configuration = object({
      name                 = string
      subnet_id            = string
      public_id = string
    })
  }))
}
