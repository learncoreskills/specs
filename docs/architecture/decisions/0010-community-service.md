# ADR-0010: Optional community service

## Status
Accepted for building, not for opening, 2026-12-30. Feature 099 US6. **Legal review: not done** (see below).

## Context
The blueprint asks for card popularity and rankings. Shared counts cannot be computed on one device, so this is the
first server-side data about players (ADR-0006 and constitution IV require a decision record for it).

## Decisions
- **R1 Same Worker.** `/api/community/*` in `app/apps/community-api`, stored in Cloudflare D1. One host, one deploy.
- **R2 Opt-in by an adult.** Off by default. Joining needs the adult check and an explicit agreement. A child who has
  not joined sends nothing.
- **R3 Minimal data.** Random player id, generated nickname (never typed), optional country chosen from a list,
  unlocked card ids, day of joining. No name, alias, age, answer, score, cookie or stored IP address.
- **R4 The player id is the only credential.** It stays on the device. No accounts, no recovery.
- **R5 Totals are counted, not submitted.** The server counts distinct card ids from the published list. Play in a
  client-only game cannot be proven; rate limiting (Workers Rate Limiting, keyed by IP, nothing stored) limits abuse.
- **R6 Deletion.** Leaving or deleting the child deletes the profile and its cards; a failed deletion is retried.
- **R7 Backup.** Daily D1 export, encrypted with a passphrase, kept 30 days (`app/.github/workflows/daily.yml`).
- **R8 Never needed for learning.** Every failure is silent on child screens.

## Switches
Both are off. The server answers 404 while the `DB` and `LIMITER` bindings are commented out in `app/wrangler.jsonc`;
the site shows no link and sends nothing while `communityEnabled` is false in `config/siteConfig.ts`.

## Legal review (owner, `specs/BACKLOG.md` item 7, required before opening)
To cover: GDPR basis and parental consent for children under 15 (French rule), whether a nickname with a country is
personal data here, information notice, retention, data-subject requests, Cloudflare as processor and data location,
and Quebec Law 25.

| Date | Reviewer | Outcome |
|---|---|---|
| | | |

## Consequences
The project now has data it must protect, back up and delete on request. To switch on: review recorded above, create
the D1 database, apply the migrations, uncomment the bindings, set `communityEnabled`, and set
`COMMUNITY_BACKUP=on` with the `D1_BACKUP_PASSPHRASE` secret.
