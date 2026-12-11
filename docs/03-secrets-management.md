# Secrets management

- Local: `app/.env.local` (gitignored). `app/.env.example` lists keys only. Gitleaks pre-commit hook and GitHub push protection block leaks.
- Azure: secrets live in `<env>-kv-nextjs`; the Static Web App's managed identity has `Key Vault Secrets User`. Seed values via Azure CLI/Portal, never Terraform tfvars.
- CI/CD: Azure DevOps service connections use Workload Identity Federation (OIDC); no client secrets.

## Variables

| Name | Where | Notes |
| :--- | :--- | :--- |
| `NEXTAUTH_SECRET` | Key Vault secret `NEXTAUTH-SECRET` | server only |
| `NEXT_PUBLIC_APP_ENV` | app setting | `local`/`dev`/`test`/`prd` |
