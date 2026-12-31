---
name: island-mini-games
description: Turn every activity of one maths island into mini-games that share the island's world and friend (spec 101, first done on Chancery). Use when asked to "do island X like Chancery" or to make an island's activities into games. Argument - the island name or id.
---

# Island mini-games

One island per run. Reference result: island `chance` (Chancery), spec `specs/feature/101-chancery-mini-games/`.
Repo of the games: `../subjects/mathematics`. Design inputs: `docs/activity-sweep/`.

## 0. Check first
- The island has a kit in `docs/activity-sweep/island-design-kits.md` and rows in `math-activity-definitions.xlsx`.
- No finish loop or `scripts/finish` process is running (it commits and deploys whatever is in the maths tree), and
  the maths tree is clean. Never stop a loop yourself; ask.
- Work on main. Commit and push only when the owner asks.

## 1. Scenes (one sonnet sub-agent)
Write `docs/activity-sweep/scenes/<island>.md`, in the shape of `scenes/chancery.md`: island arc (a place per grade),
shared rules, keepsakes, per game Scene / Friend / Play / Right-Wrong / Harder, and a Check section (maths fixes,
guessable games, too-alike games, age fit). No K games unless the catalogue has K skills for the island.

## 2. World and shared frame (main session)
- `worlds/<world>/world.json` (one variant per grade) + `theme.css`: copy `worlds/chancery/`, change the palette.
- `worlds/<world>/shell.js`: copy `worlds/chancery/shell.js`; replace the friend drawing (`dede`, same shapes as
  the friend in the app's `components/sea/drawings/friends.tsx`), the lantern progress, and the friend's name in the
  common strings. Keep the protocol, rounds, helpers and `var Fair` name (games call it).
- Colours only as theme tokens. After any frame or theme change, reassemble every game of the world.
- Build ONE reference game, pass assemble + validate + test:game, then hand out the rest.

## 3. Build (one sonnet sub-agent per grade, in parallel)
Brief each agent with `builder-brief.md` (this folder) plus: island folder, world, grade, variant, activity ids.

## 4. Integrate
- New activities: add to `catalogue/<grade>.json` under their skill (`role` reuse, `status` built).
- Assemble + validate every game of the island; `npm run lint`, `typecheck`, `catalogue:check`, `activities:versions`.
- PowerShell: `npx vitest run engine/gameConformance.test.ts src scripts` (over 10 minutes: run in background).
- Look at them: `node <this folder>/shoot.mjs <mathematics dir> <island> <outDir>` (needs `npm i playwright` next to
  a copy of the script in a temp folder), then read the `sheet*.png` images. Check clipped text and games that do not
  fit a 390px phone.
- `node engine/play/serve.mjs 3100` → `http://localhost:3100/?game=<id>` for the owner's review.

## 5. Finish
- The builder brief asks for 10 rounds. Check variety: every game must give 10 different questions.
- Short spec `specs/feature/<next>-<island>-mini-games/spec.md`, naming what was simplified from the design.
- Blog write-up (`../blog/CLAUDE.md`) before calling it finished.
- The welcome card (first finished game on an island wins its friend) is already in the app for every island.
- Report: games built, checks run, checks skipped, what was simplified.
