# Mintopia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it was clean (Chartlands, spec 102, committed as `a7d017f`); check
  again, other island builds may be in progress.
- No `scripts/finish` loop running.

## 1. World `worlds/mintopia/`
`worlds/Mintopia.md` (the plan) exists; the folder does not.

`world.json`: `id` mintopia, `name` Mintopia / Mintopia, `subjectArea` "money" (check against the world schema),
`mascot` 🪙, `props` 🪙 👛 🏷️ 🧾 ⚖️, mood "Sunny treasure market with tills and stalls.", voice "Piécette the
coin-crab runs a stall or goes shopping. Cheerful and patient. Celebrate trying.", rules as in Chartlands plus
"Handing over coins and giving change are the maths." and "Money is dollars and cents in both languages."

Variants:

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Penny Green | #a6dcff | #e6f6ff | #9ed67f |
| g1 | Treasure Table Market | #ffd98a | #fff1cc | #d8b36a |
| g2 | Till Street | #ffc2a0 | #ffe9da | #c3a184 |
| g3 | Price Tag Arcade | #b8e3c4 | #e9f8ed | #a9b98a |
| g4 | Café Quay | #9fd6e0 | #e0f4f7 | #b9946a |
| g5 | Grand Bazaar | #c9b4f0 | #efe8ff | #a8886f |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#4a3b10; --soft:#fbeec4; --veil:rgba(74,59,16,.88)`
- replace `--barbu*` with `--piecette:#f4c542; --piecette-dark:#b8860b; --belly:#ffe08a`
- add coin and note tokens: `--copper:#d0875a; --silver:#cfd8e3; --gold:#f2c230; --pink:#f3a8c0` (notes also use
  `--green`, `--blue`)
- `.counter` background: striped market cloth, `repeating-linear-gradient` of `--soft` on `--paper`
- `.friend.happy .claw` animation "clink" (claws tap twice) instead of `.stamp`
- scene classes: `.spin` (coin turning, scaleX), `.tag` (swing), `.hop`, `.shine`

## 2. Frame `worlds/mintopia/shell.js`
Copy **`worlds/chartlands/shell.js`** (`ui_` keys, `table`). Keep protocol, rounds, helpers and `var Fair`. Drop
`wheel`, `chart`, `tally`.

### Friend `piecette(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `NEW_FRIENDS.piecette`, middle
size: w 20, h 18; drawing recipe in the same file, helpers in `shapes.tsx`). `viewBox="0 0 120 110"`, class
`friend <pose>`, everything in `<g transform="translate(60 98) scale(1.5)">`, back to front:

1. for s = -1 and 1, each in `<g class="claw">`:
   - arm `M(s*17) -18 l(s*11) -9`, stroke `--piecette-dark` 5
   - coin claw: circle (s*30, -30) r 8, fill `--piecette`, stroke `--piecette-dark` 2.5
   - leg `M(s*16) -9 l(s*9) 8`, stroke `--piecette-dark` 4
2. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--piecette-dark`
3. body: ellipse (0,-21) r(20,18) `--piecette`
4. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
5. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint at (x-1.35, y-1.8)
6. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`)
7. crest coin on the head: ellipse (0,-43) r(9,3.5) `--belly`, stroke `--piecette-dark` 2

Poses: idle; `happy` (both claw groups raised by translate(0,-8), a coin above each); `shrug` (claws lowered, frown).

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | The market is closing. Well traded! | Le marché ferme. Bien joué ! |
| yes | Yes! The coins clink into Piécette's claws. | Oui ! Les pièces tintent dans les pinces de Piécette. |
| again | Not yet. Count again, then try. | Pas encore. Recompte, puis réessaie. |

All other keys as in Chartlands.

### Progress
Ten `◉` coin tokens, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400x300: warm sky and sun; a striped stall awning with swinging price tags; a till with its drawer open (left);
stacks of coins and hanging scales (right); two spinning coins; ground; Piécette (pose `happy`) hopping in the middle
at x115 y108, 170x156. Animate only under `body:not(.rm)`.

### Helpers (build once here; builders may not edit the frame)

Money is **integer cents** in all game logic, ids and answers. `F.num`, `F.money`, `F.pct`, `F.pad`: copy from the
proportia frame if it exists by then, with the same names (`F.money(v)` takes dollars: call `F.money(cents / 100)`).

| Helper | Does |
|---|---|
| `F.num(v, places)` | decimal point in en, decimal **comma** in fr |
| `F.money(v)` | en `$3.45`, fr `3,45 $`; whole dollars without decimals (`$2`, `2 $`) unless `{fixed:true}` |
| `F.cents(c)` | en `45¢`, fr `45 ¢` |
| `F.pct(v)` | en `25%`, fr `25 %` |
| `F.pad(onChange)` | digit buttons, decimal key, erase; `value()` is a point-decimal string or null |
| `F.toCents(string)` | `"3.45"` or `"3,45"` to `345`, else null |
| `F.coin(v, opts)` | SVG coin as a button face; G2+ values in cents, G1 plain units (`opts.plain`); size, edge, metal and number all differ |
| `F.note(v, opts)` | SVG bill, same rules |
| `F.picture(piece)` | K picture coin or note from `{kind, colour, big, edge, emblem}`; `opts.rubbing` draws it grey |
| `F.tray(o)` | drawer of coin buttons plus a dish; tap to add, tap in dish to remove; optional limits; **no total**; `value()` is the cents list largest first, or null |
| `F.receipt(lines)` | paper receipt whose lines are buttons |

French spaces before `$`, `¢`, `%` are no-break spaces (U+00A0). Screen-reader labels of coins use the same words.
Read the "Currency", "Shared by all games" and "Build conventions" sections of the scene doc, and scan its Build notes
for further shared needs before writing the reference game.

## 3. Reference game
`coin-value-sort` (G1, variant g1): coin drawing plus sorter. Pass assemble, validate and `test:game` before handing
out the rest.

## 4. Builders (one sonnet agent per grade, `builder-brief.md`)
Island `money`, world `mintopia`. Maths ranges: the game's Build note in the scene doc, then `shared/world-games/`:
`mintopia.ts`, `common.ts`, and for K and G1 `shopkeeper.ts`, `coinFree.ts`, `coinShop.ts`, `coinPairs.ts`,
`coinBelt.ts`, `nameMoney.ts`, `coinSwap.ts`, `coinShelf.ts`, `coinRace.ts`. `index.ts` (deleted by the builder) only
names `family` / `kind`. K and G1 games with their own file are good designs: port their rules and fairness checks, and
the wording of their existing strings (hints and reasons), with the scene component in `shared/scenes/world/`.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (4) | coin-match-shop, coin-memory, preschool-money-play, what-can-i-buy |
| 2 | G1 (12) | coin-row-race, coin-snap, coin-swap-shop, coin-value-sort (reference, done), corner-shop-pay, count-the-fives-purse, enough-or-short, purse-or-price, purse-total-puzzle, syllabus-g1-counts-coins-to-20, syllabus-g1-pays-for-an-item, syllabus-g1-recognises-coins-and-values |
| 3 | G2 (13) | basket-total-builder, coin-combinations-same-amount, coin-purse-fill, count-up-change-till, exact-change-bag, fewest-coin-challenge, greedy-coin-hint, money-coin-shop-scene, symbol-price-tags, syllabus-g2-finds-totals-and-change-within-100, syllabus-g2-makes-amounts-with-different-coins-fewest, syllabus-g2-uses-currency-symbols-and-writes-amounts, write-the-amount |
| 4 | G3 (9) | best-buy-pair, can-i-buy-it, cents-dollars-swap, price-tag-writer, shop-till-change, shopping-basket-total, syllabus-g3-adds-subtracts-money-and-gives-change, syllabus-g3-compares-prices-and-decides-affordability, syllabus-g3-writes-money-in-decimal-notation |
| 5 | G4 (9) | can-i-afford-it, cashier-counter, change-count-back, change-detective, party-shopping-list, price-times-quantity-shop, split-the-bill, syllabus-g4-estimates-total-cost-and-checks-change, syllabus-g4-solves-multi-step-shopping-problems-decimals |
| 6 | G5 (9) | best-buy-shelf, change-check-till, discount-ladder, per-100g-label-race, receipt-error-hunt, sale-price-calculator-shop, syllabus-g5-compares-offers-by-unit-price, syllabus-g5-stays-within-budget-after-discount, twenty-euro-basket |

Add to each brief: "Use F.money / F.cents / F.pct / F.num for every number on screen; French strings write `3,45 $`,
`45 ¢`, `pièce`, `billet`, `cent` (never euro or centime)." K games must work without reading: speak the goal, no
text on things to choose.

## 5. Versions
Next major of each activity's current `activity.json` version:
- 3.0.0 now, so **4.0.0** (9): the four K games, coin-row-race, coin-snap, coin-swap-shop, coin-value-sort,
  syllabus-g1-recognises-coins-and-values.
- 2.0.0 now, so **3.0.0** (the other 47).

## 6. Integrate and check (skill step 4)
- No catalogue additions (56 of 56 catalogued; the design kit needs none).
- Screenshots: `shoot.mjs <maths dir> money <outDir>`; look once in French as well (comma, `$` position, long labels).
- `shared/world-games/mintopia.ts`, its nine sibling files, their tests, strings and the `Coin*`, `NameMoney` and
  `Shopkeeper` scene components in `shared/scenes/world/` probably lose their last user (only money folders import
  `mintopia.ts`): leave them, note it in spec.md (as 102 did).
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
