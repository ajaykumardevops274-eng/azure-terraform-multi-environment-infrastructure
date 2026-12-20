# Terraform and Azure DevOps troubleshooting

| Symptom | Likely cause | First checks |
| --- | --- | --- |
| `terraform.exe ENOENT` | Terraform not installed/on PATH for the agent | Run `terraform version`; verify installer task and agent PATH |
| Backend `403 AuthorizationPermissionMismatch` | Storage data-plane RBAC, networking, or wrong identity | Check service connection identity, Storage Blob Data Contributor scope, storage firewall and propagation |
| `Unreadable module directory` | Wrong relative module path or case mismatch | Check `source` relative to the calling module and actual folder name |
| Terraform state lock | Another operation running or abandoned lease | Check active runs; investigate before any force-unlock |
| `terraform validate` fails | Missing provider/module initialization or invalid configuration | Run `terraform init -backend=false` in the environment root |
| Pipeline working directory not found | Wrong environment folder or variable expansion | Print working directory and list files on agent |
| VM admin password missing | Sensitive variable not supplied | Configure secured `TF_VAR_password` through approved secret mechanism |

## Safe diagnostics

```bash
terraform version
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform providers
```

For Azure access, check the **intended** subscription with `az account show`. Never print access tokens, passwords, pipeline secrets or the complete state file into build logs.

## State safety

- Do not manually edit the remote state blob.
- Do not use `terraform force-unlock` until you confirm no active operation owns the lock.
- Never copy a production state file into a public repository.
- Use `terraform plan -refresh-only` to inspect state reconciliation separately from normal infrastructure changes.
