# Chronia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/chronia/` (exists: reuse, do not redesign)
`world.json` already has `id` chronia, `name` Chronia / Chronia, `subjectArea` "time", `mascot` 🦉, props, voice,
rules and variants `morning`, `noon`, `dusk`. Keep all of it; add one variant per grade (keep `--accent` default):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Sunny Cottage | #ffd9a8 | #fff1dc | #b9d9a3 |
| g1 | Bell Tower Square | #cfe8ff | #f3f9ff | #d9c08a |
| g2 | Chronia Station | #a9dcff | #eaf7ff | #a8d08d |
| g3 | Clockmaker's Lane | #f6c9a8 | #fdeedd | #c8b88a |
| g4 | Timetable Junction | #c3b4ee | #ece7ff | #9aa58a |
| g5 | Sky Harbour | #9bc4e8 | #dcedfa | #8ab3b0 |

`theme.css`: start from `worlds/chartlands/theme.css` (the frame needs its classes), keep Chronia's tokens
(`--ink:#1d2b3a; --paper:#ffffff; --accent:#ffd23f; --hot:#d6336c; --night:#101820; --glow:#ffd23f;
--soft:#bfe3ff; --rail:#6b5b4b; --radius:14px`, the font) and `.dark-board`, `.msg`, `.big`. Then:
- add `--wood:#8a5a33; --red:#d93d44; --blue:#2f6fe0; --green:#1f8a4c; --yellow:#e0a100; --purple:#7c4ddb`
- replace `--barbu*` with `--tictac:#8b95ef; --tictac-dark:#4a52a8; --belly:#eef0ff; --beak:#f0a030; --brass:#c9962e`
- `.counter` background: station planks, `repeating-linear-gradient` of `--soft` lines on `--paper`
- `.friend.happy .wing` animation "ring" (wing and bell swing, 3 times) instead of `.stamp`
- scene classes: `.hand` (rotate), `.swing` (bell, pendulum), `.puff` (steam rise), `.hop`
- `.clock`, `.board` digits, `.track`, `.cal` grid rules for the helpers below

## 2. Frame `worlds/chronia/shell.js`
Copy **`worlds/chartlands/shell.js`** (`ui_` keys, `sorter`, `stepper`, `choice`, `table`). Keep protocol, rounds,
helpers and `var Fair`. Drop `wheel`, `chart`, `tally`.

### Friend `tictac(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `tictac`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(60 100) scale(2)">`, back to
front:

1. ear tufts: `M-8 -36l-11 -11l-2 15Z` and `M8 -36l11 -11l2 15Z`, `--tictac-dark`
2. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--tictac-dark`
3. body: ellipse (0,-21) r(20,18) `--tictac`
4. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
5. eye discs: circles (±6.8,-27) r6.8 `--paper`
6. beak: `M-4 -21h8l-4 6Z` `--beak`
7. chest clock: circle (0,-9.9) r5.4 `--paper`, stroke `--ink` 1.5; hands `M0 -9.9v-3.6M0 -9.9h2.7` stroke `--ink` 2
8. eyes: ellipses (±6.8,-27) r(4.5,5.2) `--ink`, each a r1.6 `--paper` glint up-left
9. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (as on the card; shrug: `M-4 -15q4 -4 8 0` and head group tilted 8°)

Added for the game (not on the card): a small brass hand bell in `<g class="wing">` on the right, resting when idle,
raised when `happy`.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | Every clock is on time! | Toutes les horloges sont à l'heure ! |
| yes | Yes! Tictac rings the bell. | Oui ! Tictac sonne la cloche. |

All other keys as in Chartlands.

### Progress
Ten `◷` marks, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: golden sky and low sun; clock tower on the left with two turning hands and a swinging bell; a small
station roof with a dark departure board on the right; a toy train with steam puffs on a rail along the ground;
drifting calendar pages; Tictac (pose `happy`) hopping in the middle at x115 y108, 170×156. Animate only under
`body:not(.rm)`.

### New helpers (build once here; builders may not edit the frame)

| Helper | Does |
|---|---|
| `F.clock(o)` | analogue face SVG: `h`, `m`, `hands` shown, `roman`, `onNumeral`, optional wedge; `set(h,m)`; no digital text, aria-label spoken only for given (not child-set) clocks |
| `F.handButtons(o)` | hour −/+ and minute −/+ real buttons with configurable steps, driving an `F.clock` |
| `F.time(h, m, mode)` | en `3:05`, `2:05 p.m.`, `14:05`; fr `3 h 05`, `14 h 05`, `2 h 05 de l'après-midi` |
| `F.say(h, m)` | words: "quarter to five" / "cinq heures moins le quart", "vingt-trois" style |
| `F.dur(min)` | `1 h 30 min`, `45 min` |
| `F.day(i)`, `F.month(i)`, `F.date(d, m)` | localised names, Monday = 0, fr "1er mars" |
| `F.slots(cards, slots)` | tap a card then a slot (ordering, stones, pads); value = ids in slot order or null |
| `F.calendar(o)` | month grid with rings, stamps, tappable squares and weekday heads |
| `F.timeline(o)` | ticks between two times, marker by − / + buttons, arcs on demand |
| `F.board(rows)` | dark departure board table |
| `F.pad(onChange)` | digit pad with erase; fields for h and min or `:`; decimal comma shown in fr. Copy from the proportia frame if it exists by then |
| `F.num(v, places)` | as above: copy from the proportia frame if it exists by then |
| `F.hear(text)` | speaker button that reads a label (K cards, day tiles) |
| `F.hourglass(pic)` | sand timer drawing with a replay animation |

Rule for every game: `answer()`, `example` and ids stay language-neutral (`14:05`, `90`, `1.25`); only the screen is
localised.

Read "Shared by all games" and "Build conventions" in the scene doc and scan the Build lines for further shared needs
before writing the reference game.

## 3. Reference game
`set-the-clock-hour` (G1, variant g1): exercises `F.clock`, hand buttons and `F.time`. Pass assemble, validate and
`test:game` before handing out the rest.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `time`, world `chronia`, variant = grade in lower case. Sources: the game's Build line in the scene doc, then
`shared/world-games/chronia.ts`, the per-game files it imports and `common.ts`. `index.ts` (deleted by the builder)
only names `family` / `kind` / `grain`. Picture and event lists are copied into the game that uses them; games do not
import each other.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (17) | preschool-routine-order, story-strip-order, what-comes-next, before-now-later, before-after-pairs, time-word-sort, preschool-when-does-it-happen, sky-clock-order, sun-moon-sort, calendar-corner, preschool-yesterday-today-tomorrow, preschool-how-long, race-the-timer, preschool-days-in-order, week-song, preschool-day-after, preschool-what-day-was-it |
| 2 | G1 (16) | set-the-clock-hour (reference, done), syllabus-g1-time-hour-half-hour, half-past-clock-set, hour-or-half-sort, clock-match-snap, digital-twin-writer, syllabus-g1-compares-and-orders-durations, race-the-sand-timer, how-long-does-it-take, seconds-minutes-hours-sort, days-of-week-order, yesterday-today-tomorrow, syllabus-g1-months-and-seasons, year-wheel-builder, calendar-treasure-dates, syllabus-g1-finds-date-on-calendar |
| 3 | G2 (18) | chronia-station-clock-g2, quarter-clock-match, set-the-clock-quarter, syllabus-g2-time-five-minutes-quarter-hour, count-fives-clock, read-the-minute-hand, am-or-pm-day-sort, digital-analogue-match, how-many-in-a-year, syllabus-g2-days-weeks-months-counts, time-unit-ladder, days-in-each-month, month-length-rhyme, hour-hop-line, how-long-timeline, syllabus-g2-finds-durations-in-whole-and-half-hours, half-hour-train-trip, lesson-timetable-gap |
| 4 | G3 (11) | clock-minute-hunt, syllabus-g3-tells-time-to-minute-converts-12-24, roman-face-clock, time-match-three-ways, clock-jump-line, syllabus-g3-calculates-duration-within-hour, timeline-across-the-hour, when-does-it-end, syllabus-g3-converts-hours-minutes-seconds, leap-year-detective, calendar-day-count |
| 5 | G4 (12) | clock-twins-match, syllabus-g4-converts-12-hour-and-24-hour-times, syllabus-g4-reads-timetables-and-plans-journeys, timetable-lookup-cards, plan-my-trip, connection-catcher, elapsed-time-number-line, finish-time-finder, night-train-duration, syllabus-g4-calculates-durations-crossing-hours-midnight, calendar-jump, syllabus-g4-uses-calendar-date-weeks-ahead |
| 6 | G5 (11) | syllabus-g5-converts-seconds-minutes-hours-days-years, decimal-hours-converter, minutes-to-hours-and-minutes, journey-duration-calculator, timetable-detective, overnight-train-planner, syllabus-g5-plans-multi-leg-journey-timetables, syllabus-g5-handles-time-zone-differences, world-clock-sun-map, schedule-the-call, time-difference-ruler |

Not converted: baseline-calendar-time-basics (main session: leave untouched).

Add to each brief: "Show every time, duration and date through F.time / F.dur / F.date; French strings use French
formats. K: everything usable without reading, with F.hear on word cards. No game depends on a timer or reflex."

## 5. Versions
Next major of each activity's current `version`: activities at 2.0.0 become **3.0.0**, those at 3.0.0 (most K)
become **4.0.0**, `chronia-station-clock-g2` 0.2.0 becomes **1.0.0**. Read each `activity.json`.

## 6. Integrate and check (skill step 4)
- No catalogue additions (85 of 85 catalogued; Station Master is already primary in G2-TIM-2).
- Station Master is used by tests: `engine/chroniaStationClock.test.ts` drives its DOM ids (`#start`, `#send`,
  `#hUp` ...) and must be rewritten or removed for the framed game; `engine/validateGame.test.ts` mutates its source
  (world name, strings); `tests/games.test.ts` injects a `fetch` after `(function () {`; `tests/islandBundles.test.ts`
  expects its labels "Station Master" / "Chef de gare" (keep them). Builders do not edit these: main session does.
- `time` keeps one non-game activity (the baseline), so its island bundle still exists.
- Screenshots: `shoot.mjs <maths dir> time <outDir>`; look once in French and once with reduced motion.
- `shared/world-games/chronia.ts`, the per-game files only it imports and the `timewords` / `calcorner` / ... screens
  they drive lose their last user: leave them, note it in spec.md (same as 102). Check with grep that no other island
  imports one before ever deleting.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
