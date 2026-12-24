
variable "rgs" {
  description = "Azure Resource Groups configuration"
  type        = any
}

variable "vnets" {
  description = "Azure Virtual Networks configuration"
  type        = any
}

variable "subnets" {
  description = "Azure Subnets configuration"
  type        = any
}

variable "nsgs" {
  description = "Network Security Groups configuration"
  type        = any
}

variable "public_ips" {
  description = "Azure Public IP configurations"
  type        = any
}

variable "nat_gateways" {
  description = "Azure NAT Gateway configurations"
  type        = any
}

variable "nsg_associations" {
  description = "Subnet NSG associations"
  type        = any
}

variable "nat_public_ip_associations" {
  description = "NAT Gateway Public IP associations"
  type        = any
}

variable "nat_subnet_associations" {
  description = "NAT Gateway subnet associations"
  type        = any
}

variable "nics" {
  description = "Network Interface configurations"
  type        = any
}

variable "vms-linux" {
  description = "Linux Virtual Machine configurations"
  type        = any
}

variable "admin_password_linux" {
  description = "Linux VM administrator password"
  type        = string
  sensitive   = true
}
