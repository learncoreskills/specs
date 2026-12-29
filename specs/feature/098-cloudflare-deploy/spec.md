# 098: One build, deployed to Cloudflare

**Status**: implemented, waiting for Cloudflare setup and domain cutover.

## Goal
A commit on `main` in `app`, `specs`, `blog` or `mathematics` updates the site. No built site is stored in git;
`distrib` is retired.

## Requirements
- FR-001: `app/scripts/assembleSite.mjs` builds the whole site from the four repos, locally and in CI.
- FR-002: the build reads blog, docs and subject content from what it just built, never from the live site.
- FR-003: `app`'s CI/CD deploys the folder to Cloudflare Workers static assets (`app/wrangler.jsonc`).
- FR-004: `specs`, `blog` and `mathematics` run their checks, then start `app`'s workflow.
- FR-005: unknown paths get the app shell with status 404, as before.

## Secrets
| Repo | Secrets |
|---|---|
| app | `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`, `READ_TOKEN` (read: specs, blog, mathematics) |
| specs, blog, mathematics | `APP_DISPATCH_TOKEN` (actions: write on app) |

`mathematics` still needs `READ_TOKEN` for its own checks. `DISTRIB_DEPLOY_TOKEN` is no longer used.

## Cutover
- [ ] T001 Add the secrets above.
- [ ] T002 Push the four repos; check the site on the workers.dev address (set app variable `SITE_URL` to it).
- [ ] T003 Delete the GitHub Pages DNS records, uncomment `routes` in `wrangler.jsonc`, push, remove `SITE_URL`.
- [ ] T004 Archive `distrib`; delete `DISTRIB_DEPLOY_TOKEN`.
- [ ] T005 Blog post (en + fr).
