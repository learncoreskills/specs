# Schemas and contracts

Where each rule is defined. The file named is the source of truth; this page only says what is where.

## Subject

A subject is one repository under `subjects/`, shown to the child as a sea of islands.

| What | Where |
|---|---|
| What a subject gives the app (`SubjectModule`) | `app/packages/core/subject-contract/src/module.ts` |
| Its sea: islands, creatures, groups (`SubjectSea`) | `app/packages/core/subject-contract/src/sea.ts` |
| Published manifest and version compatibility | `.../src/manifest.ts`, `compatibility.ts`, `version.ts` |
| One island | `islands/<island>/island.json`; `npm run sea` writes `sea.json` from them |

## Catalogue

`catalogue/subject.json` lists levels and topics; `catalogue/<grade>.json` lists the skills of a grade and the games
attached to each. Schema: `catalogue/catalogue.schema.json` in the subject. Rules a schema cannot express (unique ids,
order, known competencies) are checked by `npm run catalogue:check`. All names and descriptions carry `en` and `fr`.

## Activity manifest

`activity.json`, validated against `app/packages/core/activity-kit/src/manifest.schema.json`.

| Field | Meaning |
|---|---|
| `id` | folder name; unique in the subject |
| `version` | the game's own version |
| `interfaceVersion` | the activity contract it targets |
| `format` | `choice`, `numeric`, `scene` or `game` |
| `grade` | `P`, `K`, `G1` to `G9` |
| `competencyIds` | what the game practises (at least one) |
| `tiers` | levels of difficulty |
| `icon` | one emoji |
| `key`, `weight`, `competencyLabels`, `defaults`, `estimatedMinutes`, `settings` | optional |
| `game` | for `format: "game"`: protocol, world, languages |

## Activity contract

- A game with questions default-exports `defineActivity({ manifest, strings, generate, present })` from
  `@learncoreskills/activity-kit`. `generate(tier, rng)` is deterministic; `present(question)` returns the prompt, and
  options or a scene. Answer formats are in `activity-kit/src/formats/`.
- A standalone game is a `game.html` page in a sandboxed frame that reports its results to the app.
- Every activity passes the shared conformance suite and imports no other activity.

The full plugin contract, scenes and answer encodings:
[activity engine and plugins](../../specs/domain/activity-engine-and-plugins/spec.md).

## Stars

One rule for every game (`app/packages/core/mastery-engine/src/round.ts`):

| Right on the first try in a round | Stars |
|---|---|
| round finished | 1 |
| 50 % or more | 2 |
| 80 % or more | 3 (2 at most if a hint or a creature helped) |

An answer counts towards mastery only if it is right on the first try without help. Mastery scoring:
[mastery and scoring](../../specs/domain/mastery-and-scoring/spec.md).

## Collection

One friend per island, found by playing; nothing is bought or drawn at random
(`app/apps/web/src/domain/sea/friendQuest.ts`).

- The path opens one topic at a time: the next opens when every game of the current one has a star.
- A topic gives a keepsake when all its games have 3 stars.
- A friend's card is grey (1 star on every game of a grade on the island), pale (2) or in colour (3).
- The friend grows with the highest grade finished (`growth.ts`). A card or a step never goes back.

## Design system

- Rules: [design principles](../product/design-principles.md), [style and glossary](../product/style-and-glossary.md).
- Shared scenes, art and feedback: `app/packages/core/activity-ui/`. Games use them instead of one-off styles.
- Child screens: targets of at least 44 px, works at 360 px wide, keyboard reachable, reduced motion honoured,
  meaning never by colour alone, no links out and no tracking.
