terraform {
  required_version = ">= 1.5.0"
}

module "network" {
  source = "../../modules/network"
  name   = "dev-net"
  cidr   = "10.10.0.0/16"
}

module "firewall" {
  source            = "../../modules/firewall"
  name              = "dev-fw"
  allowed_ssh_cidrs = var.allowed_ssh_cidrs
  allowed_http      = true
}

module "compute" {
  source         = "../../modules/compute"
  count          = 1
  name           = format("dev-app-%02d", count.index + 1)
  instance_type  = var.instance_type
  subnet_hint    = module.network.cidr
  ssh_public_key = var.ssh_public_key
}

output "hosts" {
  value = [for c in module.compute : c.instance_name]
}

output "firewall_rules" {
  value = module.firewall.rules
}
