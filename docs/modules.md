# Modules & Roles Reference

## Terraform modules

| Module | Path | Responsibility |
| :--- | :--- | :--- |
| `network` | `terraform/modules/network` | VPC / subnet layout and baseline routing |
| `compute` | `terraform/modules/compute` | Host compute instance provisioning |
| `firewall` | `terraform/modules/firewall` | Inbound/outbound security rules |

Environments live under `terraform/envs/dev` and `terraform/envs/prod`, each with a `terraform.tfvars.example`.

## Ansible roles

| Role | Path | Responsibility |
| :--- | :--- | :--- |
| `common` | `ansible/roles/common` | Base OS packages and host defaults |
| `ssh_hardening` | `ansible/roles/ssh_hardening` | Hardened `sshd` configuration + restart handler |
| `docker_host` | `ansible/roles/docker_host` | Container runtime setup |
| `node_exporter` | `ansible/roles/node_exporter` | Prometheus host metrics exporter + restart handler |

## Local checks

```bash
terraform fmt -check -recursive terraform
(cd terraform/envs/dev && terraform init -backend=false && terraform validate)
(cd ansible && ansible-playbook -i inventories/dev.ini site.yml --syntax-check)
```
