# 097 — Plan

Spec: [spec.md](spec.md). Code: `app/apps/web/src`; creature data in `subjects/mathematics/sea.json`.

## Approach

All new rules are pure functions in `domain/sea/`, computed from the atlas (stops and stars). Nothing new is
saved for the path, keepsakes, fill or card states: they follow from the stars, which are already saved.

| Piece | Where |
|---|---|
| Topics, current topic, open stops | new `domain/sea/topicPath.ts` |
| Mist on the path | `components/sea/SeaIsland.tsx`, `sea.css` |
| Next game stays among open stops | `domain/sea/questLogic.ts` (`stepAfterRound`; `nextStep` already takes the first stop in order) |
| Keepsakes, star count, friend step, card state, star hunt order | new `domain/sea/friendQuest.ts` |
| One friend per island | `sea.json` `creatures` (16, one `home` each), names in `i18n/seaNames.ts`, drawings in `components/sea/drawings/` |
| Saved data | `storage/quest.ts`: per-friend step replaces the shared `look`; old friends keep at least that look |

## Order and compatibility

1. Phase 1 (path) changes only the app. It works with today's horn quest.
2. Phase 2 adds the friends to the app first, then to `sea.json`: the app already ignores a creature it cannot
   draw, so either order of deployment is safe. `groups` stays in the subject contract and becomes empty.
3. Phase 3 (collection) needs phase 2.

`subjects/mathematics` is committed and deployed by the maths finish job; check it is stopped before editing `sea.json`.

## Testing

Unit tests for the pure rules; component tests in `SeaPage.test.tsx` and the collection; `scripts/validate.ps1 -Repo app`.
