# Brief: preschool-name-the-group (grade P)

Decision: REDESIGN. Reference: PK.DAT.1 (sort by one attribute, says the rule). Competency has no frameworkSkillId (comment: "no match in new reference"); map it to mathematics.P.21.

## Current state
- Bank: syllabus-content-p/src/banks/nameTheRule.ts, template-multiple-choice. 6 rules x 3 levels, at most 18 items, unseeded.
- Prompt is 3 emoji plus the text "What do these have in common?". Options are English or French WORDS ("fruit", "des animaux marins"). A 3-5 year old cannot read them, so the child reads and picks a button.
- L3 "word + picture" has a wrong option that is a single unrelated emoji. It teaches nothing and is not a misconception.
- Rules are semantic categories only (fruit, animals, vehicles). Colour, shape and size, which PK.DAT.1 names, are only partly present (circles, squares). The distractors are random other categories.
- Feedback is generic. No scene, no audio-first prompt, no reduced-motion handling.
- Sibling preschool-odd-one-out covers sorting by one attribute. Rule-naming is unique to this activity, so keep it.

## Objective
The child sees a tray of objects that share a rule and chooses the picture that shows the rule. They do not read.

## Target experience
- Scene: reuse PickGroupScene. Show 3-4 objects in a "group" tray. The child taps one of 2-3 big picture cards (an exemplar plus a label icon), or drags one extra object into the tray (does it belong?). Prompt is spoken via TTS and shown as a short caption (4 words or fewer).
- Ladder (seeded, so no fixed order):
  - L1: category rule (fruit, animals), 2 cards, distractors from a clearly different category.
  - L2: attribute rule (colour, shape, size), 3 cards. Attribute rules may use the same object type, for example 3 red things of different kinds.
  - L3: close distractors. An item matches colour but not kind, so the child has to separate the attributes. Add a "which does NOT belong" variant.
- Variety: seed-picked rule, members and distractors from a pool of at least 12 rules and 6+ emoji per rule, so at least 30 distinct items.
- Cards and tray targets are at least 44px (aim for 64px).

## Misconception feedback
- Picked a colour match when the rule is kind: "They are the same colour, but look at what they ARE."
- Picked a size match when the rule is shape: highlight the shared attribute in the group with a glow, then show the correct card.
- Always replay the group with the shared attribute outlined. Do not just say "wrong".

## String keys (en + fr, no baked text)
- nameGroup.prompt.common (What goes with these? / Qu'est-ce qui va avec ?)
- nameGroup.prompt.notBelong
- nameGroup.rule.{fruit,animals,vehicles,seaAnimals,red,blue,round,square,big,small}, used for spoken labels and aria-labels only
- nameGroup.fb.sameColourNotKind
- nameGroup.fb.sameSizeNotShape
- nameGroup.fb.showRule
- nameGroup.fb.correct
- nameGroup.a11y.tray (aria: "A group of {n} {rule}" / "Un groupe de {n} {rule}")
- nameGroup.a11y.card
- French is about 30% longer, so captions must fit two lines.

## Reduced motion and a11y
- No bounce or fly-in. Highlight with an outline plus a static glow.
- Every card has a screen-reader label with the object name.
- Rule labels are never colour-only. Use shapes or icons as well.

## Acceptance
- No on-screen word is needed to answer. Prompts have TTS audio in en and fr.
- At least 30 distinct seeded items across 3 levels, and no unrelated-glyph distractors.
- Each level's distractors are misconception-based.
- Tests in tests/name-the-group.test.ts updated for ladder, uniqueness and en/fr parity.
- competency frameworkSkillId set to mathematics.P.21.

## Repos touched
subjects/mathematics (syllabus-content-p bank, competencies, tests), app (strings, PickGroupScene config if needed), specs (this brief).
