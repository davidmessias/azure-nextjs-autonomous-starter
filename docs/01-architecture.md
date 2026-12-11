# Architecture

Each environment (`dev`, `test`, `prd`) has its own resource group `<env>-rg-nextjs`, containing a Static Web App `<env>-swa-nextjs` (Free tier, system-assigned identity) and a Key Vault `<env>-kv-nextjs` (RBAC). Terraform state is shared: resource group `shared-rg-tfstate`, storage account `sttfstatedavidmessias` (no hyphens allowed in storage names), container `tfstate`, one key per environment.

**Single region (mandatory):** all resources, including Terraform state, live in `westeurope`. Azure Static Web Apps only supports West Europe, Central US, East US 2, West US 2 and East Asia, so West Europe is the only EU option. Requires the subscription to be allowed to create resources there (see region access request).

**Naming convention (mandatory):** `<env>-<resource-type>-<workload>` with the environment as the PREFIX (`dev`, `test`, `prd`; `shared` for cross-environment resources). Never put the environment at the end.

**Tagging (mandatory):** every Azure resource carries `project=azure-nextjs-autonomous-starter`, `repository=davidmessias/azure-nextjs-autonomous-starter`, `managed-by=terraform` and `environment=<env|shared>`. Module resources must accept and apply a `tags` variable.

```mermaid
flowchart LR
  PR[GitHub PR] --> CI[Azure DevOps CI] --> Dev --> Test --> Approval --> Prd
  SWA[Static Web App] -- managed identity --> KV[Key Vault]
```

Terraform layout: `infra/bootstrap` (one-time state), `infra/modules/*`, `infra/environments/*.tfvars`.
