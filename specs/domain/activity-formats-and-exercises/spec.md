# Activity Formats and Exercises

**Status**: implemented (with the known gaps in section 12)
**Also merged**: 079, 081-085, 087 (section 16)
**Sources**: `specs/{002,014,015,020,021,033,034,035,036,037,038,039}-*` (see section 14)
**Scope boundary**:
- The plugin contract, scenes, template factory contract, `Question`/`Plugin`/`MasterySignal` types: `activity-engine-and-plugins`.
- Scoring, pass thresholds, 30 s timeout rules, advancement: `mastery-and-scoring`.
- Place-value activities (`place-value-*` packages, `*PvActivities`, specs 021 follow-ups and 062-069, rounding, powers of ten, multiply/divide by ten): `place-value-activities`. They are NOT specified here.
- Pre-school ("P") activities and `baseline-*` packages: `preschool`.
- URLs, tabs, grade navigation: `navigation-and-urls`. Language switching and string tables: `i18n`.

This document specifies the **practice content**: which exercises exist in the hand-built packages and in the
reworked syllabus banks, exactly how each generates questions per internal grade, the answer formats, and the
rules that every exercise obeys. Someone must be able to rebuild these exercises from this file alone.

---

## 1. Purpose

A child practises one skill at a time in a short, fair, ramped session of 10 questions. Each exercise is
deterministic (same grade and seed give the same questions), constructive (questions are built to satisfy the
rule for the grade, never generated and filtered) and ramps through its own **internal grades** (1..N difficulty
rungs). Answers are typed numbers or tapped choices. Every answered question emits exactly one mastery signal.

Two families are covered:

1. **Generated exercises** (hand-written packages, procedural generators): four mental-arithmetic exercises and
   eight number-sense exercises.
2. **Reworked syllabus banks** (content banks fed to the shared template factories): seven activities that were
   rebuilt so they test the skill the syllabus bullet names (classification, ordering, ruler reading, ...).

## 2. Vocabulary

| Term | Meaning |
|---|---|
| **Grade** (internal grade) | The per-exercise difficulty rung, `1..gradeCount`. A plugin throws for any grade outside its range. Formerly called "tier". |
| **target Grade** (`targetGrade`) | The fixed curriculum placement of a competency (`P`, 1..5), formerly "target Level". A different concept from Grade; never merge them in one control or label. |
| `gradeCount` | Number of internal grades of a competency: 4 for counting range, 5 for mental arithmetic and most number sense, 2 for most syllabus-bank activities, 1 for pre-school. Never assume 5. |
| Competency | `id` (e.g. `math.addition.mental`), `targetGrade`, `gradeCount`, optional `frameworkSkillId`, `prerequisiteIds` (soft), `scoreInputs`. |
| Exercise / activity | A registered `ExerciseDefinition`: `key`, `label`, `icon`, `pluginId`, `competency`, `competencies[]`, optional `weight` (default 1, share of the skill score), `createSession(grade, seed)`, `createMasterySignal(...)`. |
| Plugin | The generator: `generateQuestion(grade, seed)`, `validateAnswer(question, answer)`, `toPresentation(question, lang?)`. |
| Presentation | The renderable form of a question. `{kind:"equation", equation, scene?}` (typed number answer) or `{kind:"choice", prompt, options:[{id,label}], scene?}` (tap an option; the submitted answer is the option `id`). |
| Normalized question | `{ raw, id, grade, presentation, presentationFr?, correctAnswer }`. `presentationFr` is the same question rendered with `lang="fr"`; when a plugin has no French content it equals `presentation`. |

## 3. User scenarios and acceptance criteria

**US-1 Practise one activity (primary).** A child opens an activity from the Activity tab (one button per activity
available at the selected school grade) and gets a 10-question session.
- AC1: exactly 10 questions, all from that activity, all generated at the grade passed in the selection.
- AC2: each question allows one attempt; feedback shows immediately (correct / wrong with the correct answer
  revealed, or timed-out); the next question follows after the feedback delay.
- AC3: each answered or timed-out question records exactly one mastery signal tagged with that question's own
  competency id and grade.
- AC4: reopening with the same seed yields identical questions in identical order.

**US-2 Typed-number answers.** For an equation presentation the child types a number in a numeric input and
submits; submit is disabled while empty and after feedback. Correct iff the number equals `correctAnswer`
(strict equality; for `correctValue` 0 the child must type `0`).

**US-3 Choice answers.** For a choice presentation the child taps one of 2-4 options (real, focusable buttons).
The answer submitted is the option id. Options are shuffled per question but ids are stable per bank entry, so
the same entry answered in English or French yields the same answer id.

**US-4 Mixed sessions (mechanism retained).** The session composer can interleave several selected exercises, each
at its own grade, in one 10-question session (FR-FMT-004). The shipped Activity tab always passes a single
selection; the old checkbox "pick several operations then Start" picker was retired.
- AC1: with one selection the session is exactly that exercise's own 10-question session, unshuffled.
- AC2: with N selections, 10 questions are allocated round-robin so none gets zero (N <= 10) and the total is 10;
  the collected questions are then shuffled with the session seed.
- AC3: each question keeps its own exercise grade and emits its own competency's signal; signals of different
  exercises are never merged.

**US-5 Bilingual content.** A child using French sees French prompts and option labels wherever the activity has
French content (all syllabus-bank activities do; see FR-FMT-040 for the English-only exceptions).

**US-6 Reworked activities test the named skill.** The seven reworked activities in section 8 do not restate
their answer in the prompt, have at least one plausible distractor, and exist in en and fr.

**US-7 Progress survives renames.** Stored mastery signals/exports that used `tier` or `level` fields are migrated
idempotently to `grade` / `targetGrade`; no mastery percentage changes (FR-FMT-070).

## 4. Shared functional requirements

IDs are stable; cross-document references use them.

### Sessions and determinism
- **FR-FMT-001** A session has exactly 10 questions (`SESSION_LENGTH`). Each package's `createSession(grade, seed)`
  builds it by seeding an RNG with `seed` and drawing 10 sub-seeds `Math.floor(rng() * 0xffffffff)`, calling
  `generateQuestion(grade, subSeed)` for each, in order. Same `(grade, seed)` gives a deep-equal session.
- **FR-FMT-002** Each package owns a local copy of the PRNG (mulberry32: `state = seed>>>0; state=(state+0x6d2b79f5)>>>0; t=state; t=imul(t^(t>>>15), t|1); t^=t+imul(t^(t>>>7), t|61); return ((t^(t>>>14))>>>0)/4294967296`) and `randInt(rng,min,max)=min+floor(rng()*(max-min+1))` (inclusive). Packages do not share an RNG module or logic (activities are autonomous plugins; only components are shared).
- **FR-FMT-003** Question ids are `${pluginId}-${grade}-${seed}` (for the packages here: `mental-addition-3-12345`, `number-sense-skip-counting-2-99`, `syllabus-g1-half-and-quarter-1-7`). The session composer and the practice session identify a question's owning exercise by the id prefix `${pluginId}-`, falling back to the first selection.
- **FR-FMT-004** Mixed-session composer (`composeMixedSession(selections, seed)`):
  - throws if `selections` is empty or has a duplicate `exerciseKey`;
  - orders selections by the registry's fixed exercise order (not caller order); if none match a loaded exercise it throws (avoids an infinite loop when the subject has not loaded);
  - allocates counts round-robin over the ordered selections one at a time until 10 are assigned (earlier exercises get the remainder);
  - builds each exercise's own session at that selection's grade and takes the first `count` questions of each;
  - with exactly one selection returns the slice unshuffled (parity with a plain single-exercise session); with more, shuffles all slices with a Fisher-Yates driven by mulberry32(seed);
  - returned `NormalizedSession.grade` is a vestige (first selection's grade); consumers read each question's own `.grade`.
- **FR-FMT-005** Question generation is constructive, never generate-and-filter, except where a bounded, explicitly documented resample exists (distinct second value in compare questions; shuffles that must not equal the sorted order).
- **FR-FMT-006** Every generator throws `invalid grade: <g> (must be an integer in 1..N)` for a non-integer or out-of-range grade. Bank-driven plugins also throw `no content bank entries for grade: <g>` when the bank has no entry for the grade.
- **FR-FMT-007** One mastery signal per answered/timed-out question: `{competencyId, grade, correct, timeMs, timestamp, questionId, correctAnswer, submittedAnswer, endReason?}`, where `grade` is the question's grade, `correctAnswer` is the presentation's correct answer and `endReason` is one of `correct | wrong-answer | timeout`. Speed never changes correctness.

### Answer formats
- **FR-FMT-010** Typed numbers are used where the answer is a number (arithmetic, next/previous, skip counting, squares recall, LCM, numeric syllabus-bank prompts). Choice answers are used for classification, parity, yes/no, naming, comparison, ordinals, Roman numerals, ordering-as-candidate-lists and rule identification.
- **FR-FMT-011** A choice question has 2-4 fixed options. The submitted answer is the option id and correctness is `answer === correctOptionId`.
- **FR-FMT-012** Yes/No questions use option ids `yes` / `no` with labels `Yes` / `No`.

### Terminology and migration
- **FR-FMT-070** The per-exercise difficulty is called **Grade** everywhere (UI label `Grade <n>`); the competency field is `targetGrade`. Stored signals and exports using `tier`/`level` are migrated to `grade`/`targetGrade` idempotently on load/import; running twice changes nothing; mastery percentages are unchanged.
- **FR-FMT-071** Grade (practice rung) and target Grade (curriculum placement) must stay visibly distinct wherever both can appear.

### Content rules
- **FR-FMT-040** Language coverage: syllabus-bank activities and all template-based content carry `en` and `fr` for every prompt, option and item. The hand-built generators for mental arithmetic and number sense currently emit English-only prompt/option text (`presentationFr` equals `presentation`); equations are numeric and need no translation. Exercise labels and descriptions are localized in the app string tables (`exercise.<key>.label`, activity descriptions). See section 12.
- **FR-FMT-041** Bank-driven activities need multiple distinct entries per internal grade (reworks: at least 3 per grade, and at least 3 per question kind per grade where the activity mixes kinds).
- **FR-FMT-042** Prompts must not contain the numeral that is the answer (see length-in-cm zero-start entries, where the mark count is written in words).
- **FR-FMT-043** Reworks keep identity exactly: competency id, plugin id, exercise `key`, `frameworkSkillId`, `targetGrade`, `gradeCount`, `scoreInputs`. The superseded bank is removed (not kept in parallel). Each reworked activity has a dedicated automated test.

---

## 5. Mental arithmetic (specs 002, 014, 015)

Four exercises, each `targetGrade: 1`, `gradeCount: 5`, typed-number answer, equation presentation
`"<a> <op> <b>"` rendered by the UI as `<equation> = ?`.

| Exercise key / plugin id | Competency id | `frameworkSkillId` | Soft prerequisites (`prerequisiteIds`) | `scoreInputs` |
|---|---|---|---|---|
| `addition` / `mental-addition` | `math.addition.mental` | `mathematics.G1.12` | `math.addition.baseline-concrete` | activity itself + `math.addition.baseline-concrete` |
| `subtraction` / `mental-subtraction` | `math.subtraction.mental` | `mathematics.G1.17` | `math.addition.mental`, `math.addition.baseline-concrete` | activity + both |
| `multiplication` / `mental-multiplication` | `math.multiplication.mental` | `mathematics.G1.18` | none | activity |
| `division` / `mental-division` | `math.division.mental` | `mathematics.G1.19` | `math.multiplication.mental` | activity + `math.multiplication.mental` |

Labels/icons: Addition ➕, Subtraction ➖, Multiplication ✖️, Division ➗. The `frameworkSkillId`s are best-effort
matches (the framework has no per-operation mental-fluency bullet); prerequisites are soft (do not gate).

Question ids `mental-<op>-<grade>-<seed>`. Each question object carries `grade` plus the operands and the answer.

### Addition (`generateAdditionQuestion`) - operands `operandA`, `operandB`, answer `correctSum`
| Grade | Construction |
|---|---|
| 1 | `A = randInt(0..9)`; `B = randInt(0..9-A)`. Single digit, sum <= 9, no carry. |
| 2 | `A = randInt(1..9)`; `B = randInt(max(1,10-A)..9)`. Single digit, sum >= 10 (carry). |
| 3 | `B = randInt(0..9)`; `onesA = randInt(0..9-B)`; `tensA = randInt(1..9)`; `A = tensA*10+onesA`. Two digit + one digit, ones place does not carry. |
| 4 | ones digits forced to carry: `onesB = randInt(1..9)`, `onesA = randInt(max(0,10-onesB)..9)`; `tensA, tensB = randInt(1..9)`. Two digit + two digit, ones always carries. |
| 5 | carrying ones as above; `A` three digit (`hundreds 1..9`, `tens 0..9`); with probability 1/2 (`rng()<0.5`) `B` is three digit (hundreds 1..9, tens 0..9) else two digit (tens 1..9, hundreds 0). Ones place always carries. Max sum 1998. |

### Subtraction - operands `minuend`, `subtrahend`, answer `correctDifference`
Built as the exact inverse of addition: the same operand construction generates `(correctDifference, subtrahend)`
(roles relabelled `operandA -> correctDifference`, `operandB -> subtrahend`) and `minuend = subtrahend + correctDifference`.
So grade 1: minuend <= 9, no borrow; grade 2: single digits with minuend >= 10 (borrow); grade 3: two digit minus
one digit, no borrow; grade 4: two digit minus two digit, ones place always borrows; grade 5: three digit minus two
or three digit, ones place always borrows. The difference is never negative by construction.

### Multiplication - `factorA`, `factorB`, answer `correctProduct`
| Grade | `factorA`, `factorB` |
|---|---|
| 1 | each `randInt(0..2)` |
| 2 | each `randInt(0..5)` |
| 3 | each `randInt(0..10)` |
| 4 | each `randInt(0..12)` |
| 5 | `factorA = randInt(11..20)` (two digit), `factorB = randInt(0..9)` (single digit); product up to 180 |
Factors may be 0.

### Division - `dividend`, `divisor`, answer `correctQuotient`
| Grade | `divisor`, `correctQuotient` |
|---|---|
| 1 | `divisor = randInt(1..2)`, `quotient = randInt(0..2)` |
| 2 | `divisor = randInt(1..5)`, `quotient = randInt(0..5)` |
| 3 | `divisor = randInt(1..10)`, `quotient = randInt(0..10)` |
| 4 | `divisor = randInt(1..12)`, `quotient = randInt(0..12)` |
| 5 | `divisor = randInt(1..9)`, `quotient = randInt(11..20)` |
`dividend = divisor * quotient`, so division is always exact; the divisor is never 0; the quotient may be 0.
Equation shown: `"<dividend> ÷ <divisor>"`.

Behaviour to keep: signals for each operation are recorded under that operation's competency even in a mixed
session; mastery formulas are not affected by mixing (see `mastery-and-scoring`).

---

## 6. Number sense (spec 020)

Eight exercises, each its own package, plugin and competency, typed or tap answers, 10-question sessions,
English-only question text (FR-FMT-040). All competencies have `prerequisiteIds: []` and `scoreInputs` of only the
activity itself.

| Exercise key = plugin id | Competency id | `targetGrade` | `gradeCount` | `frameworkSkillId` | Label / icon |
|---|---|---|---|---|---|
| `number-sense-counting-range` | `math.number-sense.counting-range` | 1 | **4** | `mathematics.G1.0` | Counting & Number Range 🔢 |
| `number-sense-skip-counting` | `math.number-sense.skip-counting` | 1 | 5 | `mathematics.G1.3` | Skip Counting ➡️ |
| `number-sense-odd-even` | `math.number-sense.odd-even` | 1 | 5 | none | Odd & Even 🔀 |
| `number-sense-ordinals` | `math.number-sense.ordinals` | 1 | 5 | `mathematics.G1.7` | Ordinal Numbers 🥇 |
| `number-sense-negative-numbers` | `math.number-sense.negative-numbers` | 4 | 5 | `mathematics.G4.1` | Negative Numbers 🌡️ |
| `number-sense-primes-factors` | `math.number-sense.primes-factors` | 5 | 5 | `mathematics.G5.1` | Primes & Factors 🧮 |
| `number-sense-squares` | `math.number-sense.squares` | 5 | 5 | `mathematics.G5.3` | Square Numbers ⬜ |
| `number-sense-roman-numerals` | `math.number-sense.roman-numerals` | 5 | 5 | none | Roman Numerals 🏛️ |

Question ids `number-sense-<name>-<grade>-<seed>`. Distractors/option ids and shuffles are driven by the question's
RNG (deterministic). Options are always distinct.

### 6.1 Counting & number range (grades 1-4; throws outside 1..4)
Max number per grade: 1 -> 100, 2 -> 1,000, 3 -> 10,000, 4 -> 1,000,000. The first draw `randInt(0..2)` picks the kind:
- **next**: `n = randInt(0..max-1)`; presentation equation `"<n> + 1"`; answer `n+1` (typed).
- **previous**: `n = randInt(1..max)`; equation `"<n> - 1"`; answer `n-1` (typed). (Internally the prompt is "What number comes right before n?"; the UI shows the bare equation so `= ?` reads naturally.)
- **compare**: `a = randInt(0..max)`, `b` redrawn until `b != a`; choice prompt "Which number is bigger?", options `{id:"a"}` and `{id:"b"}` labelled with the numbers; correct id is the larger.

### 6.2 Skip counting (grades 1-5)
Config per grade (step, max range): 1 -> (2, 20); 2 -> (2, 50); 3 -> (5, 100); 4 -> (10, 200); 5 -> step drawn uniformly from `[2,5,10,25,50]` per question, max 500.
`start = randInt(0 .. (maxRange - 4*step)/step) * step`; sequence `[start, start+step, start+2*step]`; typed answer `start+3*step`.
Presentation: equation `"a, b, c"` plus a `number-line` scene `{min: max(0,first-step), max: answer+step, step, marked:[a,b,c], unknown: answer}` (one spare tick either side).

### 6.3 Odd and even (grades 1-5)
Max N per grade for the "identify" kind: 1 -> 20, 2 -> 100, 3 -> 1,000, 4 -> 10,000, 5 -> 10,000. Grades 1-4 always **identify**: `n = randInt(0..max)`, prompt "Is n odd or even?", options `odd` ("Odd") and `even` ("Even"), correct id = true parity (0 is even).
Grade 5: with probability 1/2 (`rng()<0.5` is the first draw) **odd-one-out**: parity chosen 50/50; three distinct numbers of that parity plus one of the opposite parity, all in 0..10,000, Fisher-Yates shuffled into options `a..d`; prompt "Which of these numbers is the odd one out?"; correct = the opposite-parity one. Otherwise **identify** with max 10,000.

### 6.4 Ordinals (grades 1-5)
Max cardinal per grade: 1 -> 5, 2 -> 10, 3 -> 20, 4 -> 50, 5 -> 100. First draw `rng()<0.5` picks the kind; then `n = randInt(1..max)`. Four shuffled options `opt-0..opt-3` (1 correct + 3 distractors): distractors are the in-range numbers near n in order `n-1, n+1, n+2, n-2, n+3, n-3` (excluding n), padded with the smallest unused numbers in `[1,max]` so there are always 3.
- **number-to-word**: prompt "What is the ordinal (position) word for n?", options labelled `ordinalWord(k)`.
- **word-to-number**: prompt "Which number is <ordinalWord(n)>?", options labelled with plain numbers.
`ordinalWord`: if `n mod 100` is 11, 12 or 13 -> `th`; else `n mod 10` of 1/2/3 -> `st/nd/rd`; else `th` (1st, 2nd, 3rd, 4th, 11th, 12th, 13th, 21st, 22nd, 101st).

### 6.5 Negative numbers (grades 1-5)
- **position**: `n` in range, 50/50 "after"/"before"; typed answer `n+1` or `n-1`; shown as equation `"<answer-1> + 1"` (always an addition, which stays valid whichever way the question was phrased).
- **compare** (choice `a`/`b`): two distinct integers in range (B redrawn on collision); correct is the **numerically smaller** one. Context `temperature`: prompt "Which is colder, a° or b°?", labels `a°`/`b°`. Context `debt`: prompt "Who owes more money: someone who owes $|a| or someone who owes $|b|?", labels `owes $|v|` (more negative owes more).
| Grade | Kind and range |
|---|---|
| 1 | position, [-10, 10] |
| 2 | position, [-20, 20] |
| 3 | compare temperature, [-20, 20] |
| 4 | compare debt, [-50, -1] (both negative) |
| 5 | 50/50 position [-100, 100] vs compare; compare 50/50 temperature [-100, 100] or debt [-50, -1] |

### 6.6 Primes and factors (grades 1-5)
`isPrime(n)`: false for n < 2, trial division to sqrt(n); 1 is never prime (the question range starts at 2, so no ambiguous "is 1 prime").
- Grades 1-2: **is-prime** only. `n = randInt(2..max)`, max 20 (grade 1), 50 (grade 2). Prompt "Is n a prime number?", Yes/No.
- Grades 3-4: **is-factor** only. `n = randInt(4..maxExclusive-1)`, maxExclusive 50 (grade 3), 100 (grade 4). 50/50 pick `d` as a real factor of n in `[2, n-1]` (if none, e.g. n prime, a random `d` in `[2,n-1]`) or a non-factor (resample up to 20 times). Prompt "Is d a factor of n?". The labelled answer is always derived from `n % d === 0`, never from the branch.
- Grade 5: first draw `randInt(0..2)` picks is-prime (max 50), is-factor (maxExclusive 100) or **common-multiple**: `a = randInt(2..12)`, `b` distinct in 2..12, typed answer `lcm(a,b)`, presented as equation `"LCM(a, b)"` (prompt text "What is the smallest common multiple of a and b?").

### 6.7 Squares (grades 1-5)
- Grades 1-3 **recognize** ("Is n a square number?", Yes/No). 50/50 force a square (`base^2`, base from `[1, baseMax]`) else a random number in `[1, numberMax]`; correct = `Number.isInteger(sqrt(n))`. Ranges: grade 1 base <= 5, numbers <= 25; grade 2 base <= 8, <= 64; grade 3 base <= 12, <= 144.
- Grades 4-5 **recall** ("What is n squared?"): `n = randInt(1..8)` (grade 4) or `randInt(1..12)` (grade 5); typed answer `n*n`; presentation equation `"n × n"`.

### 6.8 Roman numerals (grades 1-5)
Ranges: 1 -> [1,10], 2 -> [1,50], 3 -> [1,100], 4 -> [1,500], 5 -> [1,1000]. `toRoman` uses standard subtractive notation (M, CM, D, CD, C, XC, L, XL, X, IX, V, IV, I).
Direction: grades 1-3 always **read**; grades 4-5 50/50 read or write. Options `opt-0..opt-3`: the correct value plus 3 nearby distinct numbers (offsets tried in order +1, -1, +5, -5, +2, -2, +10, -10, +3, -3, +7, -7, then any other in-range value), shuffled.
- read: "Which number does the Roman numeral X represent?", labels are numbers.
- write: "Which Roman numeral represents N?", labels are numerals.

---

## 7. Shared template banks used by the syllabus-bank activities

Syllabus-bank activities (`syllabus-g1..g5` content packages) are built by factories; each factory returns
`{plugin, createSession, createMasterySignal}` from a config `{pluginId, competencyId, bank}`. Question id
`${pluginId}-${grade}-${seed}`; entry chosen by `randInt` over the entries of that grade; empty grade throws.
(Contract details live in `activity-engine-and-plugins`; the shapes below are what this domain's banks use.)

| Template | Entry shape | Presentation | Answer / validation |
|---|---|---|---|
| numeric-answer | `{grade, en:{prompt}, fr:{prompt}, correctValue}` | equation = the prompt text | typed number, `=== correctValue` |
| multiple-choice | `{grade, en/fr:{prompt, options[], correctIndex}, scene?, feedback?}` | choice; options shuffled (seeded) with ids `a, b, c...` fixed by original index | option id `=== ids[correctIndex]` |
| ordering | `{grade, direction, items:[{id, label:{en,fr}, correctPosition}]}` | choice over 4 candidate orderings | see 8.2 |
| matching | `{grade, en:{pairs:[{left,right}]}, fr:{pairs}}` | choice (first pair only) | see 8.1 |

`toPresentation(question, lang = "en")` selects `question[lang]`. The French rendering is produced by calling it with `"fr"`.

---

## 8. Reworked syllabus activities (specs 033-039)

These seven activities were first generic multiple-choice banks (spec 031) that tested the wrong thing; each was
rebuilt to match its syllabus bullet. All keep identity per FR-FMT-043 and have a dedicated test.

### 8.1 Classify triangles (spec 033)
- Key/plugin `syllabus-g3-classifies-triangles`; competency `math.geometry.classifies-triangles`; `targetGrade` 3, `gradeCount` 2, no `frameworkSkillId`; label "Classifying Triangles" 🔺; template **matching** (`template-matching`).
- Bank (en/fr, parallel by index, one entry per grade): the four pairs equilateral / isosceles / scalene / right-angled (fr: Equilatéral / Isocèle / Scalène / Rectangle) to a property description. Grade 1 descriptions are side/right-angle facts ("All three sides are the same length.", "It has exactly two sides the same length.", "All three sides are different lengths.", "It has one 90° (right) angle."). Grade 2 adds angle facts ("All three sides are equal, and all three angles measure 60°.", "Two sides are equal, and the two angles opposite those sides are also equal.", "No two sides are equal, and no two angles are equal either.", "One angle measures exactly 90°, and the other two angles add up to 90°.").
- Question: `{en:{pairs}, fr:{pairs}}`; each pair `{left:{id:"l<i>",label}, rightOptions:[{id:"r<j>",label}...] (right side shuffled once per question with one seed shared by both languages), correctRightId}`.
- Correct iff every left id maps to its paired right id (`answer[leftId] === correctRightId` for all pairs; no partial credit).
- Presentation limit: the presentation union only supports equation/choice, so `toPresentation` shows **only the first pair** (left label as the prompt, shuffled right labels as the options) and the correct answer is that pair's right id. Because the first pair is always the bank's first (equilateral), the in-app question is "which property describes Equilateral". `toPresentation` ignores `lang` (shows English; section 12).

### 8.2 Orders numbers to 1000 (spec 034, bank part)
- Key/plugin `syllabus-g2-orders-numbers-to-1000`; competency `math.number-sense.orders-numbers-to-1000`; `frameworkSkillId` `mathematics.G2.3`, `targetGrade` 2, `gradeCount` 2; label "Ordering Numbers to 1,000" 📈; template **ordering** (`template-ordering` package).
- Bank: grade 1 = ascending `199, 245, 254` (ids a,b,c); grade 2 = descending `863, 683, 638, 601` (ids a-d; harder through more items and close values). Labels are the same string in en and fr. An entry needs >= 3 items; `correctPosition` values must be a contiguous 1..N.
- Question: the entry's items shuffled by a seeded Fisher-Yates, **re-shuffled (bounded to 1000 tries) until the order differs from the correct order**; both languages share the same shuffled id order. `correctOrder` is the id sequence by `correctPosition`.
- Choices: 4 candidate orderings (`c0..c3`): the correct order plus up to 3 distractors taken from [as-presented order, reversed correct order, each adjacent swap of the correct order], de-duplicated and not equal to the correct one, then shuffled. `correctChoiceIndex` locates the correct one.
- Presentation: choice with prompt "Which list is in order from smallest to largest?" (ascending) / "Which list is in order from largest to smallest?" (descending), fr "Quelle liste est rangée du plus petit au plus grand ?" / "...du plus grand au plus petit ?"; each option label is the item labels joined with `", "`. Correct answer id `c<correctChoiceIndex>`.
- Validation accepts either an ordered id array (exact match, no partial credit) or a choice id string (`=== "c"+correctChoiceIndex`).
- Signal `correctAnswer` is `c<correctChoiceIndex>`.

### 8.3 Half and quarter (spec 035)
- Key `syllabus-g1-half-and-quarter`, plugin id the same; competency `math.fractions.half-and-quarter`; `frameworkSkillId` `mathematics.G1.24`, `targetGrade` 1, `gradeCount` 2 (grade other than 1 or 2 throws); label "Halves & Quarters" 🍕. Hand-built plugin mixing two kinds (not a single template).
- First RNG draw `randInt(0..1)` picks the kind; then one entry of that kind for the grade.
- **find-quantity** (typed number, equation presentation = the prompt): a quantity that divides evenly. Grade 1 bank: half of 8 apples (4), half of 6 stickers (3), a quarter of 8 sweets (2), half of 10 grapes (5). Grade 2: a quarter of 12 sweets (3), half of 16 marbles (8), a quarter of 16 crayons (4), half of 20 buttons (10). Prompt form "Half of 8 apples is how many apples?" / fr "La moitié de 8 pommes, ça fait combien de pommes ?".
- **recognise-split** (choice, ids `a,b`, not shuffled): is the described split into exact halves (grade 1) or exact quarters (grade 2). Four entries per grade mixing equal and unequal splits (square cut into a big and small triangle -> no; circle cut through the centre -> yes; rectangle with one much wider piece -> no; pizza in 2 same-size slices -> yes; chocolate bar in 4 with one double-size piece -> no; square folded twice -> yes; cake in 4 very different pieces -> no; ribbon in 4 equal lengths -> yes). Options are two statements such as "An exact half" / "An uneven split, not a half". Correct is index 0 or 1 per entry as authored.
- Minimum 4 entries per kind per grade in the shipped bank (requirement: >= 3). The previous vocabulary-naming bank is gone. Presentation uses `question.en` only (no `lang` argument; section 12).

### 8.4 Measures length in cm (spec 036)
- Key `syllabus-g1-length-in-cm`, plugin `syllabus-g1-length-in-cm`; competency `math.measurement.length-in-cm`; `frameworkSkillId` `mathematics.G1.30`, `targetGrade` 1, `gradeCount` 2; label "Measuring Length in cm" 📏; template **numeric-answer**.
- Task: read a ruler. Every scenario has start mark strictly less than end mark so the answer is positive. Per grade, at least one non-zero-start scenario (answer = end - start) and one explicit zero-start scenario; the shipped bank has 3 each.
- Grade 1 (marks within 0-10 cm): crayon 2 -> 9 (7), paperclip 3 -> 5 (2), zero-start ribbon whose tip is "the sixth mark after 0" (6). Grade 2 (marks within 0-20 cm): ribbon 4 -> 17 (13), leaf 6 -> 14 (8), zero-start shoelace "the fifteenth mark after 0" (15).
- Zero-start entries spell the mark in words so no numeral equal to the answer appears in the prompt (FR-FMT-042). Form: "A crayon starts at the 2 cm mark and ends at the 9 cm mark on a ruler. How long is the crayon, in cm?".
- Prompt-only (no ruler drawing scene is attached today).

### 8.5 Shape orientation invariance (spec 037)
- Key/plugin `syllabus-g1-shape-orientation-invariance`; competency `math.geometry.shape-orientation-invariance`; `frameworkSkillId` `mathematics.G1.42`, `targetGrade` 1, `gradeCount` 2; label "Shapes in Any Orientation" 🔄; template **multiple-choice**.
- Task: recognition, not a verdict on a claim. Each question names a target shape in the prompt ("Which of these is a triangle / square / circle?") and gives three property-described options. The options never name the shape; exactly one matches the target's defining properties regardless of the orientation/size stated; at least one distractor describes a genuinely different shape (e.g. "4 equal straight sides" vs target triangle) and one distractor is a near miss (e.g. 4 sides, two longer).
- Bank: 3 entries per grade (triangle, square, circle). Examples: correct "A shape with 3 straight sides, pointing downward"; "4 equal straight sides, tilted so it looks like a diamond"; "no straight sides, much bigger than the others, resting on a table". Grade 2 adds size/rotation noise ("resting on one corner, very small", "like a diamond").
- The earlier true/false bank is removed.

### 8.6 Reads simple pictogram (spec 038)
- Key/plugin `syllabus-g1-reads-simple-pictogram`; competency `math.data-graphs.reads-simple-pictogram`; `frameworkSkillId` `mathematics.G1.50`, `targetGrade` 1, `gradeCount` 2; label "Reading a Pictogram" 📊; template **numeric-answer**.
- Task: interpret a key where one picture stands for more than one item: answer = pictures x scale. Grade 1 needs scale > 1 and >= 3 distinct entries: 3 apples at 2 each (6), 4 stars at 3 (12), 5 books at 2 (10). Grade 2 (preserved): 3 stars at 2 (6).
- The pictogram is described in the prompt text ("A pictogram shows 3 apple pictures for Monday, each picture = 2 apples. How many apples were picked on Monday?"); there is no drawn chart.

### 8.7 Sorts objects by criterion (spec 039)
- Key/plugin `syllabus-g1-sorts-objects-by-criterion`; competency `math.mathematical-reasoning.sorts-objects-by-criterion`; `frameworkSkillId` `mathematics.G1.49`, `targetGrade` 1, `gradeCount` 2; label "Sorting by a Rule" 🗂️; template **multiple-choice**.
- Task: **identify the rule** that explains a shown grouping (replaces "which two go together"). The prompt describes two groups ("A red circle and a red square are in one group. A blue circle is in another group. What rule explains this?"). Options are three candidate rules ("Sorted by colour / shape / size"). Exactly one rule fully explains both groups; at least one distractor explains only part of the grouping (e.g. a shared shape). Correct index varies by entry (options are shuffled per question).
- Bank: 3 entries per grade. Grade 1: colour, shape, type of plant. Grade 2: size, shape, shape with the colour kept constant.

---

## 9. UI behaviour (practice session)

- Header: progress "<current> of 10", a progress bar, a 30-second per-question countdown gauge and `<n>s` text with an aria-label, then `<localized exercise label> · Grade <n>` and (if any) the current Passed / Not yet status with `<correct>/<total>`.
- Equation presentation: numeric `<input type="number">` plus a submit button with an accessible name; disabled while empty or after feedback. Choice presentation: a group of real buttons (focusable, grouped with an aria-label); tapping submits that option id and marks the picked one.
- An optional `scene` (number-line, count-path, pick-group, ...) is drawn by the activity stage; choice/equation controls remain accessible.
- Feedback delay default 1,200 ms (activities with animated scenes may extend it). Wrong answers reveal the correct answer (for choices, the correct option's label). If the bank entry carries per-option `feedback` keys, the matching hint shows for a wrong pick.
- Timeout (30 s): a wrong-answer signal with `endReason: "timeout"` is recorded, feedback shows, and the child must confirm they are still there before the next question appears (so an absent child does not burn through a session).
- The activity label shown is the localized `exercise.<key>.label` string, falling back to the English label.
- Mixed-session parity: a single-selection session behaves exactly as the pre-015 single-operation session.

## 10. Entities and data shapes (summary)

```
ExerciseDefinition { key, label, icon, pluginId, competency, competencies[], competencyLabels?, weight?,
                     createSession(grade, seed): NormalizedSession,
                     createMasterySignal(raw, correct, timeMs, timestamp, submittedAnswer, endReason?): MasterySignal }
NormalizedSession  { grade, questions: NormalizedQuestion[10] }
NormalizedQuestion { raw, id, grade, presentation, presentationFr?, correctAnswer: number|string }
PracticeSessionSelection { exerciseKey, grade }
AdditionQuestion { id, grade, operandA, operandB, correctSum }                 // subtraction: minuend, subtrahend, correctDifference
MultiplicationQuestion { id, grade, factorA, factorB, correctProduct }         // division: dividend, divisor, correctQuotient
Choice-style number-sense question { id, grade, kind, prompt, options:[{id,label}], correctOptionId, numericAnswer? }
OrderingQuestion { id, grade, direction, en:{items}, fr:{items}, correctOrder[], choices[][], correctChoiceIndex }
MatchingQuestion { id, grade, en:{pairs}, fr:{pairs} }
MasterySignal { competencyId, grade, correct, timeMs, timestamp, questionId, correctAnswer, submittedAnswer, endReason? }
```

## 11. Key decisions and rationale

- **Constructive generation** (build operands to meet the grade rule) so every question is valid and the same seed always replays; filtering would make determinism and distribution fragile.
- **Division built from the product** so it is always exact and never divides by zero; quotient 0 is allowed to practise the zero fact.
- **Grade 5 asymmetric roles** for multiplication/division (two-digit x single-digit) rather than a symmetric wider range, to model the mental-calculation step the curriculum asks for.
- **Subtraction is addition inverted** so subtraction facts exactly mirror addition facts at each grade.
- **Round-robin then shuffle** for mixed sessions: the total stays 10, no checked exercise is starved, and interleaving prevents blocks. Allocation order is the registry order so results do not depend on how the caller listed selections.
- **Grade rename** to match the product's Grade vocabulary; `level -> targetGrade` rename keeps the two concepts distinct; idempotent migration protects history.
- **Rework instead of patch** for the syllabus banks: replace the bank wholesale, keep identity, so stored progress is unaffected; test the named skill, never restate the answer in the prompt, keep banks bilingual and varied (>= 3 entries per grade).
- **Ordering rendered as multiple choice over candidate lists** because the presentation union has no "arrange these" kind; the template still validates an exact id order if a richer UI submits one.
- **Autonomous plugins**: each activity owns its logic; only components are shared.

## 12. Known gaps (current code behaviour)

- Mental-arithmetic and number-sense generators produce English-only prompts and option labels; `presentationFr` equals `presentation` for them. Numeric equations are unaffected.
- `template-matching.toPresentation` ignores `lang` (French shows the English first pair) and exposes only the first pair; the full pair set exists in question data but no matching UI consumes it.
- `halfAndQuarter` uses `question.en` only, so its French content is not shown in-app although the bank carries it.
- Length-in-cm, pictogram and half/quarter shape prompts are text-only; no ruler, pictogram or fraction drawings exist.
- How a selected school-grade tab maps onto a plugin's internal grade was not verified end to end: the Activity tab passes the tab's grade as the session grade, and plugins with `gradeCount < grade` throw. Confirm before changing banks.

## 13. Code map

- Generators: `subjects/mathematics/packages/{mental-addition,mental-subtraction,mental-multiplication,mental-division}/src/{generate,plugin,rng,types}.ts`; `.../number-sense-{counting-range,skip-counting,odd-even,ordinals,negative-numbers,primes-factors,squares,roman-numerals}/src/` (ordinals also `ordinal.ts`).
- Templates: `.../template-{numeric-answer,multiple-choice,ordering,matching,true-false,fill-in-the-blank}/src/factory.ts`.
- Reworked banks: `.../syllabus-content-g1/src/content.ts` (half and quarter, length, orientation, sorts, pictogram) and `competencies.ts`, `index.ts`; `.../syllabus-content-g2/src/content.ts` (`ordersNumbersTo1000`); `.../syllabus-content-g3/src/content.ts` (`classifiesTriangles`).
- Registry: `subjects/mathematics/src/{curriculum,exerciseDefinitions,pluginRegistry}.ts` (competencies, `normalizeSession`, the `ExerciseDefinition` list).
- App: `app/apps/web/src/domain/session/{mixedSession,practiceSession,exerciseRegistry}.ts`, `app/apps/web/src/hooks/usePracticeSession.ts`, `app/apps/web/src/components/{PracticeSession,SubjectPracticePage}.tsx`, `app/apps/web/src/storage/progressMigration.ts`, string tables in `app/apps/web/src/i18n/`.
- Tests: `packages/*/tests/*.test.ts` (generators, plugin presentation), `syllabus-content-g1/tests/{half-and-quarter,reads-simple-pictogram,shape-orientation-invariance,sorts-objects-by-criterion}.test.ts`, `syllabus-content-g2/tests/content.orders-numbers-to-1000.test.ts`, `template-ordering/tests/factory.test.ts`, `template-matching/tests/factory.test.ts`, `app/apps/web/src/domain/session/mixedSession.test.ts`.

## 14. Sources

- `specs/002-mental-addition-exercise`
- `specs/014-mental-subtraction-multiplication-division-exercise`
- `specs/015-mixed-operations-grade-rename`
- `specs/020-number-sense-g1-g5`
- `specs/021-place-value-g1-g5` (place-value content moved to `place-value-activities`)
- `specs/033-classify-triangles-matching-activity`
- `specs/034-ordering-activity-template` (orders-numbers-to-1000 bank only; template contract in `activity-engine-and-plugins`)
- `specs/035-half-quarter-activity-rework`
- `specs/036-measures-length-ruler-visual`
- `specs/037-shape-orientation-multiple-choice`
- `specs/038-pictogram-visual-reading`
- `specs/039-sorts-objects-criterion-rework`
- Context only: `specs/031-syllabus-activities-coverage` (bank/template origin), `018-question-timeouts`.

## 15. Printable mental-math sheet

Specified in `domain/mental-math`.

## 16. World mini-games (every activity is a game with fresh numbers)

Merged from 079, 081-085, 087. This supersedes the banked "text plus buttons" presentation described above for
Mathematics activities that define a game; sections 1-14 remain the reference for the hand-built packages.

**Where**: `subjects/mathematics`: activities in `islands/<island>/activities/<id>/` (about ten lines each:
`defineWorldGame` or the Fractopia equivalent choosing a family and its settings, plus strings), generators in
`shared/world-games/` (one file per world, `skins.ts`, `strings*.ts`, `worldSuite.ts`) and `shared/fractopia-games/`,
React scenes in `shared/scenes/{world,fractopia}/`, registration in `shared/registerScenes.ts`.

### 16.1 Scene registry

The app holds only the generic scene host and `registerScene(type, renderer, {answering?, gated?})` (package
`activity-ui`); it has no number knowledge. The subject registers its renderers as a side effect of its entry
module: `number-line` (gated in hop mode), `numeral-trace`, `ordinal-queue`, `numeral-compare`, `fraction-slice`,
`fraction-wall`, `fraction-ruler`, `fraction-game`, `world-game`. `answering` and `gated` are predicates given at
registration. The plugin engine's `Scene` type is open (`SceneBase & { type: string }`); the subject declares its own
scene shapes and uses React and `activity-ui` as peer dependencies.

### 16.2 Rules

- Questions are seeded and reproducible; numbers vary and the generator computes every answer. No hand-written banks.
- The answer happens inside the scene: the answer string equals the question's `correctId` or is judged by a rule
  (typed numbers by value, "lowest terms" also requires a reduced answer, trays by total and piece count, "any number
  strictly between").
- No timers, no lives. Touch targets >= 44px, every control a real button, reduced motion respected, keyboard path.
- Every child-visible string exists in en and fr. French uses decimal commas, spaces between thousands, "3,40 $" and
  "25 %" (narrow no-break space).
- Each activity keeps its id, competencies, tiers and labels; a conversion bumps the major version. Activities may
  import only their own folder and the shared game libraries (boundary check).
- Skins: each world has its own scenery, mascots, props, answer style and vehicle per grade; an activity's palette,
  mascot, prop and scenery order come from a hash of its id, so neighbours never look alike.
- Optional per-game `hint(question, attempts)` and `wrongReason(question, answer)` return translation keys (default
  reason: `reason.<misconception tag>`); pure, never shown before a wrong answer.
- Pictures are text glyphs, emoji and short text grids where there is no drawing mechanic; chart-reading questions are
  pick questions so the chart is shown with them.
- A child acts out the skill (counts, gives, traces, orders, compares) rather than reading a sentence and choosing text;
  wrong answers get kind, mistake-specific feedback.

### 16.3 Mechanics

- **Fraction world** (`fraction-game`): Pizza Chef, Fair-Cut Inspector, Frog Hop, Cake Duel, Treat Catch, Share Crew,
  Fraction Express (order train), Brick Builder, Fraction Oven, Balloon Pop. Plus boards: pizza slicer (colour slices,
  choose the number of equal cuts), fraction wall (fill a row, tap the bigger bar, join or remove bricks) and fraction
  ruler (hop to a tick on 0-n); wrong answers get a one-line hint (too few, too many, which mistake).
- **Other worlds** (`world-game`): Pick, Sort, Order, Keypad, Tray, Clock, Hop, Duel, Catch form the base mechanics;
  later games add dedicated ones (one component per game under `shared/scenes/world/`).

### 16.4 Question families per world

**Numeria, Chronia, Mintopia**

- Numeria: count, give, more, show, twin, next (counting on/back and skip counting), neighbour (one/ten more or less),
  order, sign, line, readLine, words, roman, oddEven, signed (integers), round, mid, kin, ladder, place, lakh, bond,
  estimate, story, ordinal.
- Chronia: clockRead, clockSet, routine, partOfDay, weekday, month, longer, duration, endTime, convert, calendar,
  leap, twelve24, timetable, zone, romanClock, say, unitOrder.
- Mintopia: coinMatch, pay (also "fewest coins" and "one coin"), purse, enough, basket, change, compare, format,
  coinSet, greedy, times, split, bestBuy, perUnit, sale, budget, receipt, estimate, shopSort, coinShelf, snap, symbol.

**Blockopolis (place value)**

blocks, build, bundle, tradeUp, frame (read / more / hidden), teen, digit (value / place / digit), compose, partition
(standard / tens / ways), zeroPlace, swap, step (±1, 10, 100, 1000; keypad, pick, hop or odometer), round, roundDec,
shift (×/÷ 10, 100, 1000, 0.1, 0.01, powers), expanded, tenTimes, decimal (to thousandths), decLine, compare, order,
powers, sigfig, precision, standard form.

**Proportia (decimals, percent, ratio)**

- decimal: point, pointSort, value, mat, compare, duel, order, line, between, round, snap, add (money and measures).
- fdp (fraction, decimal, percent): fracDec, bench, match, machine, order, half, line.
- percent: paint, squares, meaning, of, blocks, change, sale, whatPct, whole, reverse.
- multiplier: match, apply, chain, notBack, reverse, error.
- ratio: write, simplify, share, share3, scale, recipe, rate, convert, onen, stronger, kpair, table, dirInv, workers,
  trap, addMult.

**Remaining worlds**

| World | Id | Topic | Activities (at conversion) | Families |
|---|---|---|---|---|
| Chancery | prb | Probability | 43 | chance words, outcomes, fairness, fractions and grids, experiments |
| Zoomia | fl | Mental fluency | 111 | facts, bridging, tens, strategies, estimating, checking, recall |
| Patternia | alg | Patterns and algebra | 103 | patterns, equals, sequences, machines, algebra |
| Metrovia | mea | Measurement | 136 | words, scales, conversions, shapes, circles, rates |
| Geomeria | geo | Shapes and angles | 158 | flat shapes, properties, symmetry, angles, lines, triangles, circles, solids, quadrilaterals |
| Wayfinder Reach | pos | Position and movement | 83 | places, copying, turns, routes, coordinates, transformations, scale |
| Chartlands | dat | Data | 98 | sorting, graphs, line plots, line graphs, statistics, pies, choosing graphs, scatter |
| Puzzleton | psr | Problem solving | 107 | early reasoning, word problems, checking, combinations, claims, heuristics |

### 16.5 Tests

Conformance and per-activity tests; one generator check per world (distinct options, every token and placeholder
defined in both languages, safe item ids) over every grade and tier; a scene test per activity and language that plays
a question by tapping like a child and checks the activity accepts what the scene sent.
