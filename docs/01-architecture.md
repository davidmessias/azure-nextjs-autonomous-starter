# Architecture

Three isolated environments (`dev`, `test`, `prd`), each with a resource group `rg-nextjs-<env>`, an Azure Static Web App `swa-nextjs-<env>` (Free tier, system-assigned identity) and a Key Vault `kv-nextjs-<env>` (RBAC). Terraform state lives in `rg-tfstate-shared` (`sttfstatedavidmessias`, container `tfstate`, one key per environment).

```mermaid
flowchart LR
  PR[GitHub PR] --> CI[Azure DevOps CI] --> Dev --> Test --> Approval --> Prd
  SWA[Static Web App] -- managed identity --> KV[Key Vault]
```

Terraform layout: `infra/bootstrap` (one-time state), `infra/modules/*`, `infra/environments/*.tfvars`.
