
variable "vms-linux" {}
variable "admin_password_linux" {
  description = "Administrator password for Linux virtual machines"
  type      = string
  sensitive = true
}