# Architecture

All environments share ONE resource group, `rg-nextjs-autonomous` (created by `infra/bootstrap`, which also hosts Terraform state). Environments are separated by resource name: an Azure Static Web App `swa-nextjs-<env>` (Free tier, system-assigned identity) and a Key Vault `kv-nextjs-<env>` (RBAC), for `dev`, `test`, `prd`. State: `sttfstatedavidmessias`, container `tfstate`, one key per environment.

**Mandatory rule:** every Azure resource for this project lives in `rg-nextjs-autonomous` and carries the tags `project=azure-nextjs-autonomous-starter`, `repository`, `managed-by=terraform` (plus `environment` for env resources). Module resources must accept and apply a `tags` variable.

```mermaid
flowchart LR
  PR[GitHub PR] --> CI[Azure DevOps CI] --> Dev --> Test --> Approval --> Prd
  SWA[Static Web App] -- managed identity --> KV[Key Vault]
```

Terraform layout: `infra/bootstrap` (one-time state), `infra/modules/*`, `infra/environments/*.tfvars`.
