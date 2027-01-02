Copyright © 2027 CloudOpsVertex Solutions.

All rights reserved.

This repository is published for portfolio and
demonstration purposes. No permission is granted
to commercially reuse, redistribute or modify
the code without prior written consent.

# Secure Terraform CI/CD with GitHub Actions

A reusable workflow example that checks Terraform formatting and syntax, runs Checkov, and runs a static security scan. It deliberately does not authenticate to a cloud account, create a plan or apply infrastructure automatically.

## Workflow stages

1. Checkout source.
2. Install pinned Terraform CLI.
3. Run `terraform fmt -check -recursive`.
4. Initialise Terraform without a backend for this static validation example.
5. Run `terraform validate`.
6. Run Checkov against the repository.
7. Stop after static checks; no cloud credentials or deployment permissions are required.

## Setup

- Copy the workflow into a repository containing Terraform configuration.
- Review and update the Terraform version and Checkov action version according to your organisation's approved dependency policy.
- This starter does not authenticate to AWS/GCP and does not provision resources.
- For real plans, configure OIDC/workload identity federation and a remote backend. Never store long-lived cloud access keys in GitHub secrets if keyless federation is available.

## Security notes

- Pull requests from forks should not receive cloud credentials.
- Protect the default branch and require review before merge.
- Add environment protection rules before any deployment workflow.
- Treat plan files as potentially sensitive; restrict artifact access and retention.
