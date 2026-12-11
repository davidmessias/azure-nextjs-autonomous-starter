# Local development

1. `cd app; cp .env.example .env.local` and fill in values (never commit it).
2. `npm install`, then `npm run dev` (http://localhost:3000).
3. Tests: `npm run test:unit`; `npx playwright install chromium` once, then `npm run test:e2e`. Set `BASE_URL` to target a deployed environment.
4. Environment variables are validated in `app/src/env.ts`.
