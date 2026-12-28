variable "name" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "subnet_hint" {
  type = string
}

variable "ssh_public_key" {
  type      = string
  sensitive = true
}

locals {
  user_data = <<-EOT
  #cloud-config
  hostname: ${var.name}
  users:
    - name: deploy
      sudo: ALL=(ALL) NOPASSWD:ALL
      shell: /bin/bash
      ssh_authorized_keys:
        - ${var.ssh_public_key}
  packages: [curl, ca-certificates, ufw, fail2ban]
  runcmd:
    - ufw allow OpenSSH
    - ufw --force enable
  EOT
}

output "instance_name" {
  value = var.name
}

output "instance_type" {
  value = var.instance_type
}

output "user_data" {
  value     = local.user_data
  sensitive = true
}
