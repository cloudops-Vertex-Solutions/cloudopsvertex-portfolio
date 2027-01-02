Copyright © 2027 CloudOpsVertex Solutions.

All rights reserved.

This repository is published for portfolio and
demonstration purposes. No permission is granted
to commercially reuse, redistribute or modify
the code without prior written consent.


# Linux Baseline Automation with Ansible

A demonstration playbook for repeatable Ubuntu/Debian server maintenance: package updates, baseline packages, a managed operations user and Nginx deployment.

## Prerequisites

- Ansible Core installed on your control machine
- One disposable Ubuntu/Debian test VM or local lab host
- SSH access using a dedicated, least-privilege automation account with sudo rights

## Run

1. Copy `inventory.ini.example` to `inventory.ini` and replace the host and user values.
2. Confirm SSH connectivity and sudo access.
3. Run a syntax check and then a dry run:

```bash
ansible-playbook -i inventory.ini site.yml --syntax-check
ansible-playbook -i inventory.ini site.yml --check --diff
```

4. Review the changes, then execute:

```bash
ansible-playbook -i inventory.ini site.yml
```

## Notes

- The playbook targets Debian-family systems and uses privilege escalation.
- Replace the example username and SSH settings for your own lab.
- The demo creates a user but does not install or distribute SSH keys. Add approved keys through Ansible Vault or a secure secret manager in a real environment.
- Package upgrades can require a reboot; reboot handling is deliberately not automatic in this starter.
- Do not use this against employer or customer systems without written authorisation and an approved change window.
