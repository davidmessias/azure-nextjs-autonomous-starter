# ADR 001: Hosting and secrets

**Status:** Accepted

- Hosting: Azure Static Web Apps (Free tier) for $0 baseline. Next.js is deployed with `AzureStaticWebApp@0` (hybrid Next.js support, preview). Server env vars must be available at SWA build time or validation skipped via `SKIP_ENV_VALIDATION`. If full SSR is needed, revisit with App Service/Container Apps.
- Secrets: Azure Key Vault per environment (RBAC) is the source of truth. The Free Static Web Apps tier does not support managed identities or Key Vault references, so the pipeline (OIDC identity, `Key Vault Secrets User`) reads secrets from Key Vault and sets them as Static Web App app settings. Upgrading to the Standard tier (~$9/month/app) would allow managed identity and Key Vault references.
- IaC: Terraform with remote state in Azure Storage (Azure AD auth).
- Deployment auth: OIDC workload identity federation, no stored secrets.
