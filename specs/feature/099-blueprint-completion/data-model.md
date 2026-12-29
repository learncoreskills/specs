# Data model

## Community (D1, US6)

| Table | Fields | Rules |
|---|---|---|
| player | `id` (random UUID, secret of the device), `nickname`, `country` (ISO code or null), `created_day` | nickname from fixed word lists + number; no other columns |
| player_card | `player_id`, `card_id` | primary key on both; deleted with the player |

- `card_id` = `<subject>/<friend id>`; only ids in the published card list are accepted.
- Totals, popularity and rankings are queries over `player_card`.
- On the device: `lcs.community.<childId>` = `{ playerId, nickname, country, sent: [cardId] }`; absent = not joined.
  It is left out of exports sent anywhere but the family's own file or backup.

## Offline copy (US2)

- Cache `shell-<build>`: app files. Cache `sea-<subject>-<version>`: one subject's files.
- `sea-files.json` per subject: `{ version, files: [url] }`, written at assembly.
- Progress is never stored in these caches.

## Sync (US7)

- Same encrypted payload as the backup, plus `savedAt` and, per child, `deletedAt` when removed.
- Merge per child: stars = best per stop; friends, reviews = union; friend looks = highest; captain and settings =
  newest; a deleted child is restored only after the parent confirms.
