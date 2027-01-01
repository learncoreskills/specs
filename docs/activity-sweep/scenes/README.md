# Island mini-games: index

Chancery (101), Chartlands (102), Proportia (103), Fractopia (104), Metrovia (105), Zoomia (106), Mintopia (107), Numeria (108), Primoria (109), Operon Isles (110), Patternia (111), Blockopolis (112), Wayfinder Reach (113) and Puzzleton (114) are built. The 2 other islands below are **prepared, not built**
(2026-12-31). Each has a scene doc here and `spec.md` + `implementation.md` in `specs/feature/`.

| Spec | Island | World | Scene doc | Activities |
|---|---|---|---|---|
| 103 | decimals-percent-ratio | Proportia | [proportia.md](proportia.md) | 67 |
| 104 | fractions | Fractopia | [fractions.md](fractions.md) | 130 (127 designed, 3 retired) |
| 105 | measurement | Metrovia | [measurement.md](measurement.md) | 137 |
| 106 | mental-fluency | Zoomia | [mental-fluency.md](mental-fluency.md) | 112 (108 to build) |
| 107 | money | Mintopia | [money.md](money.md) | 56 |
| 108 | number-sense | Numeria | [number-sense.md](number-sense.md) | 165 |
| 109 | number-theory | Primoria | [primoria.md](primoria.md) | 74 (72 to build) |
| 110 | operations | Operon Isles | [operations.md](operations.md) | 168 |
| 111 | patterns-algebra | Patternia | [patterns-algebra.md](patterns-algebra.md) | 103 |
| 112 | place-value | Blockopolis | [place-value.md](place-value.md) | 96 |
| 113 | position-movement | Wayfinder Reach | [position-movement.md](position-movement.md) | 84 |
| 114 | problem-solving | Puzzleton | [problem-solving.md](problem-solving.md) | 104 |
| 115 | shapes-angles | Geomeria | [shapes-angles.md](shapes-angles.md) | 159 |
| 116 | time | Chronia | [time.md](time.md) | 86 (85 designed) |

## Read before building any island

- **Games always start at tier 3** (`src/resolve.ts` takes the highest tier in the manifest). Where a design gives
  ranges for T1 | T2 | T3, ramp through them with `roundIndex`, or the child only ever gets T3.
- **Shared helpers** (number, money and percent formatting, number pad and the like) are planned per island. Build
  them once and copy from the first frame that has them.
- **Old shared engines** are still imported across islands (`blockopolis.ts`, `operon.ts`, `puzzleton.ts`,
  `wordbaskets.ts`): check imports before deleting anything.
- Notes saying Chartlands is uncommitted are out of date (commit a7d017f). Still check the maths tree is clean.

## Decisions (owner, 2026-12-31: follow the suggestions)

These replace the "owner decides" points in the specs and scene docs.

| Topic | Decision |
|---|---|
| Zoomia speed | Games stay untimed. |
| Money in French | Dollars written the French way (`3,45 $`), as the design has it. Chosen for the owner, who can change it. |
| Retired and unlisted activities | Not built. |
| Large islands | Built and shipped grade by grade. |
| Existing hand-made K games | Ported into the island frame. |
| Competency ids | Fixed separately, not while building games. |

Each scene doc ends with a Check section listing the maths fixes made to the plan.

## Right and wrong without reading

The Chancery and Chartlands frames show a big tick, fireworks and a rising chime for a right answer, and shake the
board with a low tone for a wrong one. Reduced motion keeps the tick and sound only. New frames copy the Chartlands
`shell.js` and `theme.css` (the `.party` rules), so they get this too.
