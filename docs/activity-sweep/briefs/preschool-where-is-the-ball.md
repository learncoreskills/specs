# Brief: preschool-where-is-the-ball (grade P) - REDESIGN

Decision: REDESIGN (read-a-word-and-pick quiz -> place-the-toy manipulation).
Refs: PK.POS.1 (mathematics.P.19, positional words); L3 above/below/between touches K.POS.1 (covered as extension).

## Current state
- createMultipleChoicePlugin + `banks/position.ts` buildWhereIsBank (syllabus-content-p).
- Scene is an emoji text grid (box/chair + animal) with prompt "Where is the cat?" and 3-4 text word buttons
  (on/under/next to/in/between/above/below). Level 1 on/under, L2 in/next, L3 between/above/below.
- ~6 animals x 2 objects x 7 positions, deduped (~70 items). Distractors are just the other words of the level.
- Preschoolers cannot read the option words; text emoji layout is fragile (pre-wrap em-spaces), no audio/teaching feedback.
- PK.POS.1 behind / in front of never covered; no sibling covers it (movement activity is PK.POS.2).

## Objective
Child hears a position instruction ("Put the cat under the box") and places the toy there, or taps the picture
that matches the spoken word. Skill is the spatial action, not word reading.

## Target experience
- New engine scene `position-place` in app/apps/web/src/activity-engine/scenes/ (no existing scene fits; reuse
  PickGroupScene pattern for the L1 picture-pick variant).
- L1: pick-the-picture. Word spoken + shown with icon; 2-3 big scene cards (cat on box / under box / next to box). Targets on/under.
- L2: drag/tap-to-place the toy onto labelled drop zones (in, on, under, next to) around a box; snap + wiggle.
- L3: add between (two objects), above/below, then behind/in front of (overlap layering), then mixed.
- Variants: 6 animals + ball, box/chair/table/bed; seeded; no repeat target word twice in a row.
- Ladder: 2 words -> 4 words -> 6-7 words incl. behind/in front of.

## Misconception feedback
- on vs above (gap between): replay scene with toy touching the object, "On means touching".
- under vs below: show shadow/table gap; in vs on: lid animation closes over toy.
- next to vs between: highlight both neighbours.
- Wrong try: gentle bounce back and spoken correct phrase; after 2 misses auto-demo.

## String keys (en + fr, French ~30% longer: "au-dessus de", "à côté de", "en dessous de")
math.p.position.prompt.{on,under,next,in,between,above,below,behind,front} ("Put the {animal} {pos} the {object}")
math.p.position.animal.{cat,dog,chick,teddy,frog,rabbit,ball}; math.p.position.object.{box,chair,table,bed}
math.p.position.word.{...same 9}; math.p.position.hint.{touching,gap,lid,neighbours}; math.p.position.correct; math.p.position.retry
No baked emoji text in strings; scenes are SVG/emoji assets.

## Reduced motion / a11y
- Snap/bounce become instant state change; no auto-demo animation (static highlight instead).
- Drop zones and cards >=48px, tap-to-place alternative to drag; aria-label per zone ("under the box"); prompt spoken via TTS in en/fr.

## Acceptance
- No option requires reading; every item has spoken prompt and visual target.
- All 9 words covered across levels; behind/in front of added; en+fr keys complete (key parity test).
- Seeded bank >= 60 distinct items, >= 10 per level; misconception hints wired.
- Coverage gate passes (scripts/validate.ps1 -Repo all).

## Repos touched
app (new scene), subjects/mathematics (syllabus-content-p bank + content.ts), specs (spec/sweep row).
