variable "name" {
  type = string
}

variable "cidr" {
  type = string
}

locals {
  tags = {
    Name      = var.name
    ManagedBy = "terraform"
    Module    = "network"
  }
}

output "name" {
  value = var.name
}

output "cidr" {
  value = var.cidr
}

output "tags" {
  value = local.tags
}
