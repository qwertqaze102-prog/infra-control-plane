# infra-control-plane

Infrastructure control plane: Terraform modules + Ansible bootstrap roles.

Use this repository to provision and harden application hosts in a repeatable way.

## Components
- Terraform modules: network, compute, firewall
- Environment compositions: dev/prod
- Ansible roles: common, ssh_hardening, docker_host, node_exporter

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

## End-to-end flow
1. Terraform plans infrastructure objects
2. Inventory is updated with hosts
3. Ansible hardens OS and installs runtime/exporters
4. Host is ready for application rollout

## License
MIT
