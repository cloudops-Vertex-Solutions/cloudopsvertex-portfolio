# GCP Private Infrastructure with Terraform

**CloudOpsVertex Solutions**  
*Engineering Reliable Cloud Operations.*

## Overview

This independently designed portfolio project provisions a private Google Cloud workload using Terraform. It demonstrates custom VPC networking, a private subnet, controlled administrative access through IAP, outbound connectivity through Cloud NAT, and a dedicated workload service account.

This is a demonstration project, not a production deployment blueprint.

## Architecture

See [`architecture.mmd`](architecture.mmd) for the editable Mermaid diagram.

### Components

- Custom-mode VPC
- Regional private subnet with Private Google Access
- Cloud Router and Cloud NAT
- Compute Engine VM without an external IP
- IAP-only SSH ingress firewall rule
- OS Login
- Dedicated VM service account
- Logging and Monitoring writer IAM roles
- Shielded VM features

## Prerequisites

- Existing Google Cloud project with billing enabled
- Terraform 1.5 or later
- Google Cloud CLI
- Application Default Credentials
- Permissions to enable APIs and create the listed resources
- Permission to grant the two workload IAM roles

## Enable APIs

```bash
gcloud services enable \
  compute.googleapis.com \
  iam.googleapis.com \
  iap.googleapis.com \
  logging.googleapis.com \
  monitoring.googleapis.com \
  --project=YOUR_PROJECT_ID
```

The identity enabling APIs needs appropriate Service Usage permissions.

## Authenticate

```bash
gcloud auth login
gcloud auth application-default login
gcloud config set project YOUR_PROJECT_ID
```

Do not commit credentials, service-account keys, local state, or real `.tfvars` files.

## Configure

```bash
cp terraform.tfvars.example terraform.tfvars
```

Set your actual project ID. Confirm the selected zone belongs to the selected region.

## Validate and plan

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
terraform show tfplan
```

Review the plan before applying. Commit `.terraform.lock.hcl` after initialization to preserve the selected provider dependency versions.

## Deploy

```bash
terraform apply tfplan
```

## Administrator access

The human administrator needs appropriate IAP and OS Login permissions. For example, a project administrator can grant:

```bash
gcloud projects add-iam-policy-binding YOUR_PROJECT_ID \
  --member="user:YOUR_EMAIL" \
  --role="roles/iap.tunnelResourceAccessor"

gcloud projects add-iam-policy-binding YOUR_PROJECT_ID \
  --member="user:YOUR_EMAIL" \
  --role="roles/compute.osLogin"
```

Use `roles/compute.osAdminLogin` instead if administrative privileges inside the VM are required and approved. Avoid granting both unnecessarily.

Connect:

```bash
gcloud compute ssh dev-private-vm \
  --zone=asia-south1-a \
  --tunnel-through-iap
```

Adjust the instance name and zone if you changed the variables.

## Network design notes

- The VM has no external IP because its network interface has no `access_config` block.
- The firewall allows TCP/22 only from IAP's TCP forwarding range `35.235.240.0/20`, targeting VMs with the `iap-ssh` network tag.
- Cloud NAT provides outbound internet connectivity for the configured subnet.
- Private Google Access enables eligible Google API access from the private subnet.
- This project does not implement restrictive egress firewall rules. Add application-specific egress controls if required.

## IAM design notes

The VM service account receives `roles/logging.logWriter` and `roles/monitoring.metricWriter`. The `cloud-platform` OAuth scope does not itself grant IAM permissions; effective access is controlled by IAM.

The Terraform deployment identity needs permissions to create resources and grant the two project IAM roles. Use an appropriately scoped deployment identity rather than Owner or Editor where possible.

## Cost and cleanup

Compute Engine, persistent disks, Cloud NAT and related networking can incur charges. Review current regional pricing before deployment.

Destroy the demonstration resources when finished:

```bash
terraform destroy
```

## Validation limitations

A successful `terraform fmt`, `terraform validate`, or Checkov run does not prove that deployment will succeed or that the environment is production-ready. Test in a dedicated project, verify IAP and OS Login access, confirm NAT behaviour, inspect IAM bindings, and review billing.

## Originality

The configuration, resource organization, naming, diagram and documentation are independently authored for CloudOpsVertex Solutions. Official product documentation may be consulted to verify service behaviour and supported configuration. No vendor reference architecture or third-party repository is reproduced.
