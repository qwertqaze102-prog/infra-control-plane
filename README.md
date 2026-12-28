# infra-control-plane

[![ci](https://github.com/qwertqaze102-prog/infra-control-plane/actions/workflows/ci.yml/badge.svg)](https://github.com/qwertqaze102-prog/infra-control-plane/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-10b981?style=flat-square)](./LICENSE)
![Terraform + Ansible](https://img.shields.io/badge/IaC-Terraform%20%2B%20Ansible-6366f1?style=flat-square)

Infrastructure control plane combining reusable Terraform modules and Ansible hardening roles to provision repeatable, production-ready application hosts.

## Provisioning Flow

```mermaid
flowchart LR
    TF["Terraform<br/>dev / prod envs"] --> INV["Ansible Inventory<br/>inventories/dev.ini"]
    INV --> R1["Role: common"]
    R1 --> R2["Role: ssh_hardening"]
    R2 --> R3["Role: docker_host"]
    R3 --> R4["Role: node_exporter"]
    R4 --> READY["Hardened Host Ready"]
```

## Components

| Layer | Modules / Roles | Purpose |
| :--- | :--- | :--- |
| **Terraform modules** | `network`, `compute`, `firewall` | VPC/CIDR layout, cloud-init host bootstrap, SSH/HTTP/HTTPS firewall rules |
| **Terraform envs** | `dev`, `prod` | Environment compositions with `.tfvars.example` templates |
| **Ansible roles** | `common`, `ssh_hardening`, `docker_host`, `node_exporter` | Base packages, SSH hardening, Docker runtime, Prometheus host metrics |

## Terraform

```bash
cd terraform/envs/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
```

## Ansible

```bash
cd ansible
ansible-playbook -i inventories/dev.ini site.yml --ask-become-pass
```

## CI Validation

GitHub Actions runs on every push and pull request:
- `terraform fmt -check -recursive terraform`
- `terraform init -backend=false && terraform validate` for `dev` and `prod`
- `ansible-playbook -i inventories/dev.ini site.yml --syntax-check`

## Related

Part of the **[devops-portfolio-hub](https://github.com/qwertqaze102-prog/devops-portfolio-hub)** engineering suite.

## License

[MIT](./LICENSE)
