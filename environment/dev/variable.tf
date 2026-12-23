variable "rgs" {}
variable "vnets" {}
variable "subnets" {}
variable "nsgs" {}
variable "nsg_associations" {}
variable "public_ips" {}
variable "nat_gateways" {}
variable "nat_public_ip_associations" {}

variable "nat_subnet_associations" {}
variable "nics" {}
variable "vms-linux" {}
variable "admin_password_linux" {
  description = "Administrator password for Linux virtual machines"
  type      = string
  sensitive = true
}