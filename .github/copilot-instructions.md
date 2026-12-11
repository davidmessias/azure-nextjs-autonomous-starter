# Copilot instructions

- **Mandatory for every agentic session:** all Azure resources must live in the resource group of their environment (`<env>-rg-nextjs`; `shared-rg-tfstate` for Terraform state only) and be tagged `project=azure-nextjs-autonomous-starter`, `repository=davidmessias/azure-nextjs-autonomous-starter`, `managed-by=terraform`, `environment=<env|shared>`. Never create untagged resources; new Terraform modules must take a `tags` variable. Document any new Azure resource in `docs/01-architecture.md`.
- **Single region (mandatory):** everything is deployed in ONE Azure region, `eastus2` (supported by Azure Static Web Apps and allowed on this subscription; `westeurope` is restricted for it). Never deploy resources to another region; do not override `location`.
- **Naming convention (mandatory):** the environment is always the PREFIX: `<env>-<resource-type>-<workload>`, e.g. `dev-kv-nextjs`, `prd-swa-nextjs`, `test-rg-nextjs`. Never suffix the environment.
- Never hardcode secrets, tokens, or connection strings.
- A new environment variable must be added to `app/.env.example`, `app/src/env.ts`, `infra/modules/key_vault`, and `docs/03-secrets-management.md`.
- Write Vitest unit tests (`app/tests/unit`) and Playwright E2E tests (`app/tests/e2e`) with every feature.
- Update `/docs` whenever infrastructure or application behavior changes.
- Infrastructure changes go through Terraform in `infra/`; never commit `*.tfstate` or `.env*` files.
