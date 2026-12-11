# Copilot instructions

- Never hardcode secrets, tokens, or connection strings.
- A new environment variable must be added to `app/.env.example`, `app/src/env.ts`, `infra/modules/key_vault`, and `docs/03-secrets-management.md`.
- Write Vitest unit tests (`app/tests/unit`) and Playwright E2E tests (`app/tests/e2e`) with every feature.
- Update `/docs` whenever infrastructure or application behavior changes.
- Infrastructure changes go through Terraform in `infra/`; never commit `*.tfstate` or `.env*` files.
