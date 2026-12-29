# 094 — Activity engine: build standalone HTML games from (world, subject, level, description)

Status: **Draft for owner review.** Decisions taken 2026-12-17: Claude writes each game at build time; client-side only;
old TypeScript activities coexist behind a wrapper first, migrate later.

## Goal
Replace "one shared mechanic library with templated families" (083–087) as the way to grow the catalogue. Instead, an
**engine** takes a short request and produces one **standalone game**: a single self-contained `game.html` with its own
look, rules, questions and scoring, that matches its world (Fractopia, Chronia, ...) and subject skill. The app never
knows what is inside. It loads the game, talks to it through one small interface, and treats it like any other activity.

## The request (input to the engine)
```json
{
  "id": "chronia-train-timetable-g3",
  "world": "chronia",
  "subject": "mathematics",
  "competencyIds": ["G3-TIME-4"],
  "level": "G3",
  "variant": "dusk",
  "description": "Child is a station master; trains leave at given times, she sets the departure board.",
  "languages": ["en", "fr"]
}
```
`world` supplies the mood, theme, mascot and voice (`worlds/<id>/`); `variant` is optional. `competencyIds` and
`level` come from the existing catalogue and `MATH-COMPETENCY-REFERENCE.md`. `description` is free text from the owner,
or a designer agent.

## Worlds: one mood each, variants of one style
Each world owns its identity in `subjects/mathematics/worlds/<id>/`: `world.json` (mood, mascot, props, voice, rules, named
**variants**) and `theme.css` (design tokens and the base look: palette, shapes, type, buttons, panels, the dark board).
A world has exactly one mood. Its games differ by **variant** (for Chronia: morning, noon, dusk; small token overrides such as
sky, ground and accent) and by their own layout and mechanics, never by a different style. The engine, not the author agent,
writes the theme into every game: `npm run game:assemble` inserts the exact `<style id="world-theme">` block for the manifest's
world and variant (variant picked from the game id when the request does not name one) and embeds the strings. Games style
themselves only with `var(--...)` tokens; the validator rejects a missing or edited theme block, an unknown world or variant,
and any colour literal in the game's own CSS or script. The author agent receives the world's mood, voice and rules in its brief
and writes copy in that voice.

## The output: a game package
```text
activities-v2/<id>/
  request.json      the input above (reproducible)
  game.html         ONE file: inline CSS + JS + assets (SVG/emoji/canvas), no external URLs
  manifest.json     id, world, subject, competencyIds, level, version, languages, estimatedMinutes
  strings.en.json   every child-visible string, mirrored in strings.fr.json (also embedded in game.html)
  tests/            replay logs (seed + actions -> expected result) written by the generator
```

## The game contract (the only thing the app relies on)
The game runs in a **sandboxed iframe** (`sandbox="allow-scripts"`, no `allow-same-origin`) served from the app's own
static files, with a CSP of `default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:`.
No network, no storage, no cookies, no parent access (Principle IV, ADR-0006). Messages use `postMessage` with a version.

App to game:
- `init { v:1, lang:"en"|"fr", seed:int, tier:int, reducedMotion:bool, sound:bool }`
- `pause` / `resume` (app can pause when the tab hides)
- `getResult { v:1 }` at any moment; the game answers with a `result`.

Game to app:
- `hello { v:1 }` sent as soon as the game script runs; the app answers with `init`.
- `ready { v:1 }` sent once the game has drawn its first screen (the app waits 5 s for it).
- `item { competencyId, correct:bool, attempts:int, hintsUsed:int, misconception?:string }` after each question or
  round, so the app's mastery engine (Principle II) works from evidence, not from a game-chosen mastery number.
- `result { score:0..1, items, correct, total, durationMs, final }` sent when the session ends (`final:true`) and whenever the app sends
  `getResult` (`final:false` while unfinished). `score` is the game's own, over the items answered so far; `correct` counts first-try
  correct items; `total` is the planned number of items; `durationMs` is play time and excludes any time the game was paused.
- `error { message }` for a fatal fault; the app shows a friendly fallback and logs it locally.

Rules for every game:
- **Deterministic core (Principle VI).** Question content and scoring are pure functions of `seed` and the child's
  actions. Visual polish may vary. A game that calls `Math.random`/`Date.now` for questions or scoring fails validation;
  it uses the seeded rng from `seed` (the skeleton includes a 6-line mulberry32).
- **Scoring lives in the game** (its own logic, its own scale), but it must report `score` in 0..1 and per-item evidence.
- No timers that cause loss, no lives, no countdown pressure; gentle feedback (as in the 2026-12-17 hint rules).
- Touch targets >= 44px, real buttons, keyboard path, visible focus, reduced motion respected, colour never the only cue.
- en + fr strings ship together, French with decimal commas and narrow thousands spaces.
- A session is **20 different questions** (no repeats inside a session, whatever the tier), about 8-10 minutes, with at least three
  difficulty steps inside the level's tier. The pool for the tier must hold at least 20 distinct questions.

## The engine (build time, never at runtime)
A script plus role agents, in the `subjects/mathematics` repo (`engine/`):
1. `engine/build.ps1 <request.json>`: assembles the brief (request + world file + contract + skeleton + 2 exemplar
   games + competency reference rows) and hands it to a **Sonnet** game-author agent. One request per call, narrow brief.
2. The agent writes `game.html`, strings, and replay logs into `activities-v2/<id>/`.
3. `engine/validate.ts` (a script, no AI) checks the package and fails with a precise reason:
   - **Static:** single file, no `http(s)://`, `fetch`, `XMLHttpRequest`, `WebSocket`, `import`, `eval`, `localStorage`,
     `document.cookie`, `Math.random`, `Date.now` (outside visual code); size < 300 KB; manifest and strings valid; every
     `competencyId` exists in `competencies.json`; en/fr keys identical; no hard-coded child-visible text outside strings.
   - **Headless play (Playwright/jsdom):** load in the sandbox, expect `ready` within 2 s, replay each recorded action log
     for 3 seeds and compare the `item`/`result` messages to the expected ones (determinism), play a random-click monkey
     for 60 s without error, and run both languages and reduced motion.
   - **Quality gates:** an answer check, `activity-qa`, `ux-expert` (maths and both languages). Verdicts are recorded next to the package.
4. A passing package is committed. Failing ones return to the author agent with the validator's message (max 3 rounds).

The engine owns the skeleton and exemplar games; it does not own any game's logic. Games never import each other or
shared code at runtime (autonomous plugins).

## App side
- A `GameFrame` component (in the app repo) mounts the iframe, performs the handshake, forwards `init`, converts `item`
  and `result` messages into the existing attempt/mastery inputs, and shows the fallback on `error` or a 5 s ready timeout.
- A **wrapper for legacy activities** (`LegacyActivityAdapter`) exposes the existing 1662 TypeScript activities through
  the same `GameFrame`-facing interface, so the app has one activity path. No legacy activity changes.
- The catalogue (`catalogue/*.json`) accepts `{ "kind": "game", "id": ... }` entries next to existing ones. Static mapping
  pages and the incremental build pick them up unchanged.

## Phases
1. **Contract and frame.** Contract doc, JSON schema for messages, `GameFrame`, legacy adapter, one hand-written
   reference game (Chronia, G3) proving the loop end to end. Validator static checks.
2. **Headless validator.** Replay and monkey tests; mutation check (a deliberately broken game must fail each rule).
3. **Author agent.** Skeleton, two exemplars, brief builder, `engine/build.ps1`, retry loop; produce 5 games across 3 worlds
   and 3 levels; owner plays them and decides whether quality matches.
4. **Scale and migrate.** Slice-by-slice generation; legacy activities replaced
   one slice at a time only when the new game is judged better.

## Out of scope
Runtime AI generation; server-side anything; sound design; changing the mastery formula; migrating legacy activities (phase 4
is a separate spec when the owner decides); the world-map UI.

## Open questions
1. Which world and skill is the reference game (suggest Chronia G3 time, since it has a strong visual metaphor)?
2. Should games persist partial progress inside a session across a tab reload? (Default: no, the app restarts the session.)

## Acceptance (phase 1)
Reference game loads in `GameFrame` under the CSP, handshake and `item`/`result` messages reach the mastery engine, a legacy
activity renders through the adapter unchanged, validator static checks pass on the reference and fail on seeded violations
(network call, `Math.random`, missing fr key, unknown competencyId), and validate.ps1 reports ALL PASS.
