# Azure Terraform Multi-Environment Infrastructure

[![Terraform static checks](https://github.com/ajaykumardevops274-eng/azure-terraform-multi-environment-infrastructure/actions/workflows/terraform-static-checks.yml/badge.svg)](https://github.com/ajaykumardevops274-eng/azure-terraform-multi-environment-infrastructure/actions/workflows/terraform-static-checks.yml)

A hands-on **Azure infrastructure automation lab** using Terraform modules, Dev/QA/Prod environment folders, and an Azure DevOps YAML pipeline.

> **Status: learning / portfolio project.** The repository contains working-in-progress lab configuration. The README does not imply successful deployment, production readiness, or passing CI checks.

## Architecture

```text
Git repository
  |
  +-- azure-pipelines.yml (manual pipeline trigger)
  |      +-- Select dev / qa / prod
  |      +-- Terraform init + validate
  |      +-- Optional tfsec / Gitleaks / Infracost
  |      +-- Terraform plan (when enabled)
  |
  +-- environment/
  |      +-- dev/  ---> Azure state: new-dev.tfstate
  |      +-- qa/   ---> Azure state: environment-specific key
  |      +-- prod/ ---> Azure state: environment-specific key
  |
  +-- module/
         +-- resource group
         +-- virtual network
         +-- subnet
         +-- Virtual machine
```

The existing `environment/dev/main.tf` calls modules for a resource group, VNet, subnet, and Linux VM. Review the equivalent QA/Prod code and pipeline settings before deployment.

## Repository highlights

- Terraform parent/child module pattern for Azure resources.
- Separate environment directories and Azure Blob Storage remote state.
- Azure DevOps YAML pipeline with environment and scan parameters.
- Manual pipeline triggering (`trigger: none`).
- GitHub Actions static-format check for Terraform files (does not deploy Azure resources).

## Prerequisites

1. Terraform CLI compatible with the repository's provider requirements.
2. An Azure subscription with appropriate RBAC.
3. Azure CLI or workload identity federation for authentication.
4. Existing Azure Storage remote backend (resource group, account and container).
5. For Azure DevOps: an agent pool and authorized Azure Resource Manager service connection.

## Local validation (no deployment)

```bash
terraform fmt -recursive
cd environment/dev
terraform init -backend=false
terraform validate
```

`init -backend=false` downloads providers/modules without connecting to the Azure backend. It does not validate Azure access or deployed infrastructure.

## Deployment (manual, only after review)

The existing Dev backend is configured in `environment/dev/provider.tf`. Confirm the Azure tenant, subscription, backend access, variables, secrets and estimated cost before running:

```bash
cd environment/dev
terraform init
terraform plan -out=dev.tfplan
terraform show dev.tfplan
terraform apply dev.tfplan
```

**Do not commit** `dev.tfplan`, state files, or any secrets. Saved plan files can contain sensitive values. Apply only after carefully reviewing the plan.

## Security design notes

- Prefer OIDC workload identity federation and least-privilege RBAC.
- Store passwords in Key Vault or a secured pipeline secret mechanism, not committed tfvars.
- Use separate remote state keys per environment; protect the state container.
- Review network exposure, NSGs, VM authentication and public IP use.
- Require human review before production changes.
- Static checks are useful but do **not** prove a deployment is secure.

See [Architecture and improvement plan](docs/ARCHITECTURE.md) and [Troubleshooting](docs/TROUBLESHOOTING.md).

## Cleanup

In a disposable lab environment, inspect `terraform plan -destroy` and only then run `terraform destroy` from the **correct environment directory and state**. Never run destroy against shared or production resources without authorization.

## Roadmap

- [ ] Validate all three environments with the current Terraform provider.
- [ ] Add module input/output documentation and tested examples.
- [ ] Add a saved-plan approval/apply pipeline with artifact integrity checks.
- [ ] Add automated IaC security scans and secret detection.
- [ ] Document actual deployment screenshots/results after verification.
