# CI/CD and testing

Pipeline: [pipelines/azure-pipelines.yml](../pipelines/azure-pipelines.yml).

1. **CI (PRs):** gitleaks, lint, typecheck, Vitest, build, `terraform fmt/validate`, and `terraform plan` against dev.
2. **Dev:** terraform apply, deploy, Playwright E2E.
3. **Test:** terraform apply, deploy, Playwright `@smoke`.
4. **Prd:** manual approval on the `prd` Azure DevOps environment, apply, deploy, smoke.

Pipeline variables `BASE_URL_DEV|TEST|PRD` must be set.
