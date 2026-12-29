# 095 — One sea: the child side becomes one game

Status: **Steps 1–3 built (2026-12-28), waiting for the test with children (step 4).**

Source: [reference/one-game-redesign.md](reference/one-game-redesign.md) (the owner's document, with item ids and "Done when" lists) and
[reference/one-sea-prototype.html](reference/one-sea-prototype.html). Where they differ, the document wins. This spec records what is in
scope, the decisions taken while building, and what is still open; it does not repeat the document.

## Goal
A child always knows where they are and what to do next: **Map › Island › Game**, inside one frame. A finished round always counts.

## Scope
| In (built) | Out (later, see tasks) |
|---|---|
| BUG-1 to BUG-5 | QUEST-5 the party with Puff (growing is built, see 096) |
| FRAME-1 to FRAME-5, design tokens, 16 worlds as data | Quests of groups 2–4 (12 worlds, 3 creatures) |
| QUEST-1 to QUEST-4 for group 1: Numeria, Blockopolis, Operon Isles, Zoomia; starters Tizon, Plouf, Mossu; Zwip | ONE-1 Math tips, ONE-2 Math sheet, ONE-3 coming-soon subjects |
| KID-3 timer off by default, with a parent setting; the ONE-4 star rule; game names as titles (KID-1) | The rest of KID and PAR |

All 16 islands are on the map and playable now. Only group 1 has islanders and a creature.

## Decisions
1. **Saved data.** New key `lcs.quest.<childId>` (version 1): captain, best stars per stop, friends, crew, review results, boat, timer. No
   existing key or activity id is renamed. A stop is `"<tier>/<activity key>"`.
2. **Stars come from the record, not from answers.** On the first visit, history saved before 095 is turned into stars once; from then on
   stars only go up. The map, the island, the end of a round and the Parent Area read the same record.
3. **A game on two islands** shows its stars on both, and is counted once in the total.
4. **Export, import and encrypted backup** carry the quest in an optional field. Old files still load. A restore keeps the best stars and
   every friend from both sides.
5. **URLs.** `/mathematics` is the map, `/mathematics/number-sense` the island at the child's grade, `/mathematics/number-sense/g2` at that
   grade, plus `/<key island>/<grade>/review`. The crew and the captain moved to `/collection` and home became the child's main page in [096](../096-seas-collection-and-plugins/spec.md). Topic-id addresses redirect to the readable ones. Skill pages for
   grown-ups and search engines keep their addresses; an activity started there plays in the same frame.
6. **Reviews** use question-based activities only; standalone games are left out because their questions cannot be mixed.
7. **No birth year:** the quest starts at Kindergarten. Any grade is one tap away on an island.
8. **Activities are not rewritten.** They are placed in the frame; the only change is the shared number keypad (BUG-5).
9. **Removed:** galaxy, world and land pages, invented country names, round stickers, "stars out of 10".

## Requirements kept as automated checks
- Unit and component tests: star rule at 0, 1, 5, 8 and 10 out of 10; agreement of every screen after a reload; quest rules; review mix;
  powers; export and import; contrast of all 16 world colours; every sentence in English and French.
- Real browser: in `app/apps/web`, `node scripts/checkScreens.mjs <built site> [--shots <dir>] [--only <text>]`. It visits home, map, island,
  game, end of round, review, crew, captain and Parent Area in both languages at 360, 390, 600, 768, 1024 and 1280 px, and plays a full round
  of wrong answers. It checks contrast, text size, touch targets, overflow, the longest question, and that no footer, build number or ad shows.

## Success criteria
- SC-1 The browser check ends with `ALL PASS`. **Met.**
- SC-2 At least 4 children out of 5 manage each of the five tasks in section 10 of the document without help. **Open.**

## Known gaps
- Keys on the number keypad are smaller than the 72 px asked for answer buttons, so that the question and keypad fit a phone.
- Some game names are still in English on French screens (PAR-5).
- Math tips still have their own page and "Back to all lessons" link (ONE-1).
- Creature names have not been checked for trademarks; needed before launch (section 3.4).
