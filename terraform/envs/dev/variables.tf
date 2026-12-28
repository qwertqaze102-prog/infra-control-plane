variable "instance_type" {
  type    = string
  default = "cx22"
}

variable "ssh_public_key" {
  type      = string
  sensitive = true
}

variable "allowed_ssh_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}
