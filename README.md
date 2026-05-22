# PODPrint

Shopify app for AI-powered personalization and production-ready print files (DTF, DTG, sublimation, stickers) for self-fulfilled POD merchants.

Product spec: [PODPRINT_PRD.md](./PODPRINT_PRD.md). Uses the Shopify Remix app stack.

## Prerequisites

- Node.js 20.19+ or 22.12+
- [pnpm](https://pnpm.io/) 9+
- [Shopify CLI](https://shopify.dev/docs/apps/tools/cli)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (local Postgres + MinIO)
- Shopify Partner account and a dev store

## Setup

```bash
git clone https://github.com/YOUR_USERNAME/podprint.git
cd podprint
cp .env.example .env
# Edit .env with Shopify API keys from Partner Dashboard

docker compose up -d
pnpm install
pnpm exec prisma migrate deploy
pnpm typecheck
pnpm test
```

Link the app to your Shopify Partner app:

```bash
shopify auth login
shopify app config link
```

Run locally (Remix + Inngest dev):

```bash
pnpm dev
```

## Scripts

| Command | Description |
|---------|-------------|
| `pnpm dev` | `shopify app dev` + Inngest dev server |
| `pnpm dev:stack` | Docker + Remix + Inngest |
| `pnpm typecheck` | TypeScript strict check |
| `pnpm test` | Vitest unit tests |
| `pnpm test:e2e` | Playwright (needs running app) |
| `pnpm size` | Storefront bundle size budgets |
| `pnpm db:migrate` | Create/apply Prisma migrations |
| `pnpm db:studio` | Prisma Studio |

## Project layout

- `app/` — Remix admin app, API routes, Inngest
- `extensions/` — Theme personalizer, cart transform, validation, checkout UI
- `prisma/` — PostgreSQL schema and migrations
- `tests/` — Unit and e2e tests

## Environment variables

See [.env.example](./.env.example). **Never commit `.env`** — it is gitignored.

## CI

GitHub Actions runs on push/PR: install, Prisma migrate, typecheck, unit tests, and size-limit.

## Push to your own GitHub repo

This project was bootstrapped from the Shopify template. Use your own remote:

```bash
git remote remove origin   # only if origin still points at Shopify/template
git remote add origin https://github.com/YOUR_USERNAME/podprint.git
git add .
git commit -m "chore: initial PODPrint scaffold"
git push -u origin main
```

## License

MIT — see [LICENSE](./LICENSE).
