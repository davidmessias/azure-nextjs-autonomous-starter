# Architecture

Each environment (`dev`, `test`, `prd`) has its own resource group `<env>-rg-nextjs`, containing a Static Web App `<env>-swa-nextjs` (Free tier, no managed identity) and a Key Vault `<env>-kv-nextjs` (RBAC). Terraform state is shared: resource group `shared-rg-tfstate`, storage account `sttfstatedavidmessias` (no hyphens allowed in storage names), container `tfstate`, one key per environment.

**Single region (mandatory):** all resources, including Terraform state, live in `eastus2` (East US 2). It is supported by Azure Static Web Apps and allowed on this subscription; `westeurope` is restricted for it by Azure (region access). Static Web App content is served from a global CDN.

**Naming convention (mandatory):** `<env>-<resource-type>-<workload>` with the environment as the PREFIX (`dev`, `test`, `prd`; `shared` for cross-environment resources). Never put the environment at the end.

**Tagging (mandatory):** every Azure resource carries `project=azure-nextjs-autonomous-starter`, `repository=davidmessias/azure-nextjs-autonomous-starter`, `managed-by=terraform` and `environment=<env|shared>`. Module resources must accept and apply a `tags` variable.

```mermaid
flowchart LR
  PR[GitHub PR] --> CI[Azure DevOps CI] --> Dev --> Test --> Approval --> Prd
  PL[Pipeline OIDC identity] -- reads secrets --> KV[Key Vault]
  PL -- sets app settings --> SWA[Static Web App]
```

Terraform layout: `infra/bootstrap` (one-time state), `infra/modules/*`, `infra/environments/*.tfvars`.
