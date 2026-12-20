# Architecture and engineering decisions

## Current repository observations

- `environment/dev/main.tf` calls modules for resource groups, virtual networks, subnets and Linux VMs.
- `environment/dev/provider.tf` configures the AzureRM provider and an Azure Blob Storage backend with the `new-dev.tfstate` key.
- `azure-pipelines.yml` provides an environment parameter (`dev`, `qa`, `prod`), manual trigger, and optional scanning/plan stages.
- Module paths currently contain spaces. Keep path spelling and casing consistent, especially on Linux agents.

## Logical flow

```text
Developer
   |
   v
GitHub repository -> pull request review
   |
   v
Azure DevOps pipeline (manual)
   |
   +--> Select environment
   +--> Terraform init / validate
   +--> Optional security and cost scans
   +--> Terraform plan
   |
   v
Human review of plan
   |
   v
AzureRM provider -> Azure APIs -> RG / VNet / subnet / VM
   |
   v
Azure Storage backend -> environment-specific state
```

This is a conceptual flow; do not infer that a full approval/apply pipeline has been implemented or tested.

## Enterprise improvement backlog

1. **Identity:** Use Azure DevOps workload identity federation (OIDC) with a scoped service connection. Avoid client secrets and PATs for Azure deployments.
2. **State:** Protect the backend with data-plane RBAC, access controls, encryption, backup/versioning and separate keys for each environment.
3. **Pipelines:** Split plan and apply stages. Publish a protected saved-plan artifact, review it, and apply the exact reviewed plan after approval.
4. **Security:** Add Checkov, Gitleaks and provider/version checks with fail-on-finding policies tuned to the project.
5. **Networking:** Prefer private VM access, restricted NSGs and documented CIDR ranges.
6. **Operations:** Add diagnostic settings, Azure Monitor alerts, tagging, budgets and tested cleanup instructions.

## Verification checklist

- [ ] `terraform fmt -check -recursive` passes
- [ ] `terraform init -backend=false` succeeds for each environment
- [ ] `terraform validate` succeeds for each environment
- [ ] Backend access and service connection permissions verified
- [ ] Terraform plan reviewed and secrets checked
- [ ] Cost estimate and resource cleanup reviewed
- [ ] Deployment and teardown tested in a disposable subscription
