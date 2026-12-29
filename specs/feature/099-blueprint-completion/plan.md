# Implementation Plan: Blueprint completion

**Branch**: `main` | **Date**: 2026-12-29 | **Spec**: [spec.md](spec.md)

## Summary

Seven independent stories closing the gap with the project blueprint: remove ads and cookie analytics, offline
use, security baseline, contributor documentation, French and English seas, optional community, two-device sync.
Each story ships alone, in priority order.

## Technical Context

**Language/Version**: TypeScript, React 18, Vite (existing)
**Primary Dependencies**: existing workspaces; new only for community (Wrangler/D1, already Cloudflare)
**Storage**: browser localStorage/IndexedDB (existing); Cloudflare D1 for community only
**Testing**: Vitest via `scripts/validate.ps1 -Repo ... -Quick`; no browser automation (constitution)
**Target Platform**: phone, tablet, desktop browsers; Cloudflare Workers static assets (098)
**Performance Goals**: offline copy of one sea downloads without delaying first screen; deploy under 5 minutes (IX)
**Constraints**: no child data leaves the device except the opted-in community record and the encrypted sync file
**Scale/Scope**: 2 new subjects, at least 36 new games

## Constitution Check

| Principle | Status |
|---|---|
| I Exercise-first, II Mastery, III Progression, VI Determinism | Unchanged. New games follow them |
| IV Local-first privacy | **Amendment needed for US6**: new server component, ADR-0010. US1-5, 7 comply |
| V Plugins, IX Fast delivery | Comply. New subjects publish on their own; new checks run daily, not on the deploy path |
| VII Multi-language/subject | Complies |
| VIII Free core, paid convenience | **Amendment needed for US1**: no ads, no paid features |
| Product constraints (maths only) | **Amendment needed for US5** |
| Workflow (work on main) | Kept. Pull-request review applies to outside contributors only |

Gate: passes because each amendment is the first task of its story and nothing of that story starts before it.

## Project Structure

```text
specs/     constitution, ADR-0010, docs/ (contributor and architecture documents), domain specs
app/
  apps/web/src/ads/            removed (US1); analytics moves to src/analytics/
  apps/web/src/offline/        new (US2)
  apps/web/public/_headers     new (US3)
  apps/web/src/community/      new (US6)
  apps/web/src/backup/         merge and sync (US7)
  apps/community-api/          new Worker (US6)
subjects/french/, subjects/english/   new repositories (US5), same layout as subjects/mathematics
blog/      one en + fr post per shipped story
```

## Order and dependencies

US1 -> US2 -> US3 -> US4 -> US5 -> US6 -> US7. US1-US4 and US7 are independent of each other. US5 needs 078 and
096 T024. US6 needs legal review before public launch and needs US3 (security headers). US6's card ids must be
stable, so 097 must be deployed first.

## Complexity Tracking

| Violation | Why needed | Simpler alternative rejected because |
|---|---|---|
| First backend (US6) | Rankings and popularity need shared counts | None possible client-only |
