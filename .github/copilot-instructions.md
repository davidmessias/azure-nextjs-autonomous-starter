# Copilot instructions

- **Mandatory for every agentic session:** all Azure services and deliverables (resources, state storage, Key Vaults, apps, anything new) must be created in the single resource group `rg-nextjs-autonomous` and tagged `project=azure-nextjs-autonomous-starter`, `repository=davidmessias/azure-nextjs-autonomous-starter`, `managed-by=terraform` (and `environment` where applicable). Never create additional resource groups or untagged resources; new Terraform modules must take a `tags` variable. Document any new Azure resource in `docs/01-architecture.md`.
- Never hardcode secrets, tokens, or connection strings.
- A new environment variable must be added to `app/.env.example`, `app/src/env.ts`, `infra/modules/key_vault`, and `docs/03-secrets-management.md`.
- Write Vitest unit tests (`app/tests/unit`) and Playwright E2E tests (`app/tests/e2e`) with every feature.
- Update `/docs` whenever infrastructure or application behavior changes.
- Infrastructure changes go through Terraform in `infra/`; never commit `*.tfstate` or `.env*` files.
