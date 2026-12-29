# Brief: preschool-act-out-add-take (K.AS.1) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:592` (A67).
Repos: `subjects/mathematics` (bank `src/banks/numberFacts.ts` `buildActOutBank`, strings), `app` (scene wiring only, reuse `counters`).

## Current state
Multiple choice, 3 levels, ~21 items, all hard-coded (no seed variation). L1: 6 emoji micro-stories ("🐦🐦 sit on a branch. 🐦 flies in.")
-> pick "Some came / Some went / Nothing changed". L2: 6 scenes -> "put together or take apart?" (JOIN/SPLIT/SAME). L3: 6 pure-text stories
"Which story is about ADDING / TAKING AWAY?". Child reads a sentence and presses a text button; nothing is acted out, despite the reference
verb "acts out ... with objects, fingers or drawings". Only reference row K.AS.1 mapped; fully covered in content range (add to / take from /
together / apart) but not in action. No sibling acts out add/take (`preschool-how-many-left` is PK.AS.1 subtraction by removal only).
Coverage FULL. Text is long for a pre-reader, French longer, no aria, no teaching feedback. Distractor "Nothing changed" is fine;
L3 distractors are only the opposite operation.

## Objective
Child physically adds objects to, or takes objects from, a small set, and says which action they did (K.AS.1), no equation.

## Target experience
- Reuse `counters` scene (seeded `layoutSeed`) plus a "bin/gone pile" and an "arrives" pile. Do not build a new scene.
- L1 (show): an animated mini-scene plays one change (e.g. 2 birds + 1 flies in); child picks big icon buttons "+ come" / "- go" (picture
  + 1-2 words, plus audio). L2 (do): prompt "Make it more" or "Make it fewer": child drags/taps objects in or out; "put together / take
  apart" uses two groups the child pushes into one tray, or one group split into two trays by dragging. L3 (decide then do): spoken
  story, child acts it out on the tray, then the scene reads back "5, then 2 left, you took away".
- Totals <=5 at L1, <=8 at L2, <=10 at L3; >=4 seeded layouts per scene, emoji themes rotated (birds, cookies, cars...).
- Keep the spoken story as audio and a short caption (<=6 words); drop sentence-length stories.

## Misconception feedback
- Chose "added" when a take-away was acted: replay the objects leaving, count down aloud.
- Child moves objects the wrong way (adds when asked to take): objects bounce back softly, caption says what to do.
- "Nothing changed" chosen: show before/after counts side by side.
- Never just "try again": always replay the action, then reveal.

## en + fr string keys (both locales tested; FR ~30% longer)
`actOut.prompt.more`, `actOut.prompt.fewer`, `actOut.prompt.together`, `actOut.prompt.apart`, `actOut.choice.add`, `actOut.choice.take`,
`actOut.choice.same`, `actOut.story.<theme>.add|take` (short captions), `actOut.feedback.replayAdd`, `actOut.feedback.replayTake`,
`actOut.feedback.beforeAfter`, `actOut.feedback.wrongDirection`, aria: tray with count and object, "add one", "take one", gone pile, choice buttons.
No baked sentences or emoji in bank text; scene data carries start, change, emoji, theme.

## Reduced motion / a11y
Objects appear and vanish instantly under reduced motion (no flying/sliding); targets >=44px; screen reader announces "3 birds, 1 flies in, 4 birds"
after each action; keyboard alternative to drag (tap an object then the tray); text-prompt fallback kept for unknown scenes.

## Acceptance
Child performs at least one add or take action before the answer is accepted; L1-L3 ladder as above; all strings en+fr; deterministic seeds
(no `Math.random()`); no sentence stories above 6 words on screen; dedupe stays; existing coverage test `P.41` still passes.
