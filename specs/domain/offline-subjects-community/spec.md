# Offline use, more subjects, community, sync

**Status**: implemented; community built but switched off
**Merged from**: 099 US2, US4, US5, US6, US7 (US1 and US3 are in `ads-and-consent`)
**Code**: `app/apps/web/src/{offline,community,backup}/`, `apps/community-api/`, `app/scripts/assembleSite.mjs`,
`subjects/{mathematics,french,english}`, `subjects/_template/`
**Related domains**: `ads-and-consent`, `profiles-and-persistence`, `seo-and-deployment`, `parent-area-and-reports`.

## 1. Offline use

- A sea opened once works without the network: its games open and record stars. Progress is never stored in the
  offline caches, nor evicted to make room for them.
- The app is precached as `shell-<build>`; a sea is cached as `sea-<subject>-<version>` when first opened, from the
  `sea-files.json` (`{ version, files[] }`) written at assembly. Old versions are dropped. A new app version takes over
  on the next visit. A full device is ignored.
- Content never downloaded shows a "needs internet once" message.
- The backup page explains how local progress can be lost and offers an export.

## 2. Contributors

- Each public repository has a readme, contribution guide with terms, agent instructions and security reporting
  policy. Guides are in `specs/docs/contributing/`.
- Pull requests from outside run checks without secrets and need the owner's approval. The owner and the owner's
  agents keep working on `main`.
- Dependencies are scanned daily; findings never block a deploy. Third-party licences: `app/THIRD-PARTY.md`.
- Automated accessibility checks cover the main pages (`App.a11y.test.tsx`); contrast and layout are not covered.

## 3. French and English seas

- A subject owns its islands, topics, games, friends, drawings and card rules, and is published without a change to
  the framework. New subjects start from `subjects/_template/`.
- Each has 3 islands, 3 topics per island and 2 games per topic, maternelle to grade 2, with en and fr interface.
- Listening games use the device's speech in the sea's language and stay playable without a voice. No voice is
  recorded and no microphone is used.
- Scope and names: `docs/product/{FRENCH,ENGLISH}-COMPETENCY-REFERENCE.md`. Islands and friends: Sound, Letter and
  Story Isle with Rimo, Bibi, Lulu; Echo Bay, Letter Cove, Story Peak with Ding, Inky, Mimo.
- The parent area reports each sea separately.

## 4. Collection percentage

The collection shows, for each sea, the percentage of friends found. It never decreases.

## 5. Community (off)

Decisions, switches and the legal-review record are in ADR-0010.

- Off by default. An adult passes the adult check and agrees before anything is sent. It is never needed for learning:
  every failure is silent on child screens.
- Stored: random player id (the only credential), generated nickname, optional country chosen from a list, unlocked
  card ids, day of joining. Nothing else, and no IP address.
- Shows card popularity (once per player), a world ranking and a country ranking, counted by the server.
- Leaving, or deleting the child, deletes the profile and its cards; a failed deletion is retried.
- Device record: `lcs.community.<childId>`.

API, base `/api/community`, JSON, no cookies, `Authorization: Bearer <playerId>` for own-profile calls:

| Method and path | Body | Result |
|---|---|---|
| POST `/players` | `{ country? }` | 201 `{ playerId, nickname }` |
| PATCH `/players/me` | `{ country?, newNickname? }` | 200 `{ nickname, country }` |
| PUT `/players/me/cards` | `{ cards: string[] }` (adds only, max 500) | 200 `{ totalCards }` |
| DELETE `/players/me` | | 204 |
| GET `/cards` | | `{ "<cardId>": playersCount }`, cached 1 hour |
| GET `/leaderboard?country=FR` | | `{ top: [{ nickname, country, totalCards }], me?: { rank } }`, top 100 |
| GET `/countries` | | `[{ country, players, totalCards }]` |

Errors: 400 invalid or unknown card id, 401 unknown player, 413 too large, 429 rate limited. Unknown fields are
refused. Only card ids in the published list (`/subjects/cards.json`) are accepted.

## 6. Two-device sync

- "Sync now" on the backup page reads the family's encrypted backup, merges it with the device, writes the device,
  then saves the merged copy. Encrypted on the device; no account on a project server. The remote copy can be deleted.
- Merge (`backup/merge.ts`): best stars per stop; union of friends and reviews; highest looks; captain, crew, boat and
  timer from the newer copy. Order of syncing does not change the result.
- A wrong passphrase changes nothing. A child only in the saved copy is added after the parent confirms. Sync deletes
  nothing: a child removed on one device is offered again until the saved copy is deleted.
