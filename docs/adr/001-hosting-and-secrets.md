# ADR 001: Hosting and secrets

**Status:** Accepted

- Hosting: Azure Static Web Apps (Free tier) for $0 baseline. Next.js is deployed with `AzureStaticWebApp@0` (hybrid Next.js support, preview). Server env vars must be available at SWA build time or validation skipped via `SKIP_ENV_VALIDATION`. If full SSR is needed, revisit with App Service/Container Apps.
- Secrets: Azure Key Vault per environment with RBAC and managed identity.
- IaC: Terraform with remote state in Azure Storage (Azure AD auth).
- Deployment auth: OIDC workload identity federation, no stored secrets.
