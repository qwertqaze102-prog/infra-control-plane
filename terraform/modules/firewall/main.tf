variable "name" {
  type = string
}

variable "allowed_ssh_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "allowed_http" {
  type    = bool
  default = true
}

locals {
  rules = concat(
    [for c in var.allowed_ssh_cidrs : { port = 22, cidr = c, proto = "tcp" }],
    var.allowed_http ? [
      { port = 80, cidr = "0.0.0.0/0", proto = "tcp" },
      { port = 443, cidr = "0.0.0.0/0", proto = "tcp" }
    ] : []
  )
}

output "name" {
  value = var.name
}

output "rules" {
  value = local.rules
}
