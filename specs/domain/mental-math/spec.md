# Mental Math (printable sheets and technique trainer)

**Status**: implemented
**Sources**: merged from 073, 086, 089, 091, 092.
**Code**: `app/apps/web/src`: `domain/mentalMath/{mentalMathSheet,levelSheet}.ts`, `domain/mentalMath/techniques/`
(catalogue, per-stage generators, lesson, sheets, answer), `storage/mathTipsProgress.ts`,
`components/{MentalMathSheetPage,MathTipsListPage,MathTipsLessonPage,MathTipsDrillPage,MathTipsSheetPage}.tsx`,
routes in `App.tsx`, menu entries in `components/nav/AppNav.tsx`.
**Related**: `navigation-and-urls`, `profiles-and-persistence` (backup includes lesson progress), `i18n`.

## 1. Purpose

Two tools that make a child faster at calculation, outside the activity plugins (no mastery signals, no scores in
the progress store): a daily printable 100-question sheet per level, and a technique trainer that teaches one
calculation trick per lesson, easiest first, with a review every fifth lesson.

| Path (under `/:lang/mathematics`) | Page |
|---|---|
| `math-sheet`, `math-sheet/:level` | printable sheet |
| `math-tips` | technique list |
| `math-tips/:id` | lesson (`:id` = technique id or `review-<n>`) |
| `math-tips/:id/drill` | question mode |
| `math-tips/:id/sheet` | print mode for one technique |

## 2. Daily sheet

### 2.0 Levels

One sheet per level; the level-3 sheet is the original four-operation sheet whose generator is described in 2.3.

| Level | Range | Questions |
|---|---|---|
| k | within 20 | 50 +, 50 − |
| 1 | within 100 | 50 +, 50 − |
| 2 | within 1000 | 34 +, 33 −, 33 × |
| 3 | four operations | 25 each of +, −, ×, ÷ (original) |
| 4 | more multiplication | 20 +, 20 −, 40 ×, 20 ÷ |
| 5 | signed whole numbers −20..20 (negatives in brackets) | 25 each |
| 6 | signed decimals (1 or 2 decimal places) | 25 each |

`generateLevelSheet(level, seed)` returns exact answer strings (decimals computed in hundredths). Seed is
`level:date` (level 3 uses the date alone). The bare route is level 3; an unknown level redirects to it. A single
grade combo box (K, 1-6) picks the level and is hidden on print with the buttons. The sheet is titled with the grade
only ("Worksheet (grade 6)" / "Feuille de calcul (niveau 6)"). Printing uses a zero `@page` margin with the gutter as
padding, so the browser adds no header or footer. Questions are unique by text within a sheet; divisions are exact.


**Status**: implemented (with the known gaps below). It is a printable page, not an interactive activity plugin.
Code: `apps/web/src/domain/mentalMath/mentalMathSheet.ts` (+ `.test.ts`), `apps/web/src/components/MentalMathSheetPage.tsx`
(+ `.css`, `.test.tsx`), lazy route in `App.tsx`, link `nav.mentalMath` in `components/nav/AppNav.tsx`, strings
`nav.mentalMath` and `mentalMath.*` in `i18n/strings.ts` (en + fr).

### 2.1 Purpose

Replaces a teacher's Colab/Python (FPDF/ReportLab) workflow: a daily one-page mental-math exercise sheet (addition,
subtraction, multiplication, division) with a separate answers page, built in the browser and printed (or saved as PDF
through the browser print dialog). No server call, no new dependency.

### 2.2 Scenarios

1. Page at `/:lang/mathematics/math-sheet` (old `mental-math` paths redirect), linked from the main menu (en, fr). On load it shows a preview of 100
   exercises seeded by today's local date (`YYYY-MM-DD`), so reloading the same day shows the same sheet.
2. Print gives one A4 page of exercises (title, Date/Start/End line, Score line, 4 columns x 25 rows) and the answers
   start on a second page. Print output has no navigation, buttons, intro or footer.
3. "New sheet" sets a fresh random seed and the preview updates.
4. The answers page lists every exercise as `expression = score` in the same order and columns.
5. Title, field labels and buttons are en/fr; exercise notation is identical in both.

### 2.3 Generation rules

`generateMentalMathSheet(seed, count = 100)` is a pure function of `(seed, count)`: seed hashed to a mulberry32 PRNG.
Output items are `MentalMathExercise { expression, score }`.
- Addition `a + b`, a,b >= 0, a+b <= L, L in {10, 20, 50, 100}.
- Subtraction `a - b`, a >= b >= 0, a <= L, same L set.
- Multiplication `a x b` for a,b in 0-20, plus `a x 100` for a in 0-100.
- Division `a / b`, a in 1-100, b in 1-10, only when a is divisible by b (always exact, divisor never 0).
- Dedupe by expression text; 25 per category (100 total); for multiplication and division about 10% of picks are
  "simple" (an operand or divisor of 0 or 1): `floor(0.1 x 25) = 2`, the rest from the complex pool. Each category is
  sampled without replacement; the final 100 are shuffled (not sorted by difficulty).

### 2.4 Layout (print)

A4 portrait, `@page` margin 15 mm, row height 8.5 mm, 10.5 pt text (25 x 8.5 = 212 mm plus header fits within 267 mm
usable). Page 2 starts with `break-before: page` and an "Answers" heading. Print CSS hides site chrome (`.app-nav`,
`.site-footer`, `.house-banner`, actions, intro); on screen both pages are shown separated visually.

### 2.5 Requirements

- Reachable from the main menu in en and fr under Mathematics; all visible strings have en and fr entries (parity lint).
- Deterministic generation; default seed today's date; "New sheet" random seed.
- Exercises and answers on separate pages; the exercise page fits one page at 100 questions.
- No network request, no new npm dependency (browser print is the PDF path).
- Out of scope: JS-generated `.pdf` file, saving sheets or scores, changing counts from the UI, making it a plugin.

### 2.6 Known gaps

- No test that the default seed is today's date or that a reload gives the same sheet (only "New sheet differs").
- Generation tests do not explicitly assert add/sub level bounds, multiplication ranges, the simple-pick share in
  division or divisor != 0 beyond the exact-division check.
- Print fit and hidden-chrome selectors are CSS-only and untested (selectors partly guessed; footer ads not confirmed hidden).
- Menu link not verified to sit under a Mathematics area; no AppNav test for it.

## 3. Technique trainer

### 3.1 Scenarios

1. **List**: every technique in difficulty order, grouped in six stages, with reviews; each row shows locked, open or
   done (stars), the sheet grade it helps (K-6), best average time next to the target, and "Practise" and "Print".
2. **Lesson**: Learn (the tip in one sentence and a worked example), Try (6 guided questions, tip visible), Speed
   (10 timed questions, tip hidden). A wrong answer shows the steps built from that question's numbers.
3. **Review**: no new tip; 12 timed questions from all earlier techniques, weight `max(1, 4 − stars)`, at most 3 per
   technique; each question names its technique after it is answered.
4. **Progress per child**: a lesson opens when the previous one reached >= 80 % in Speed. Stars: 1 = >= 80 %,
   2 = >= 90 %, 3 = >= 90 % and average time under the target. Best accuracy, time and stars are kept; only a passing
   run can set the best time.
5. **Drill**: length 10, 20 or 30, tip hidden with a "Show the tip" toggle, timed, steps on a wrong answer, end screen
   with score, average seconds against the target, "Again" and "Print this technique". Only for unlocked lessons
   (others redirect to the list). Nothing is stored and stars do not change.
6. **Print**: any technique or review, no unlock needed: title, date/start/end/score lines, a boxed tip with example
   (a review lists "Techniques covered"), 100 questions, then an Answers page (a review also names each question's
   technique). Sheet seed `<id>:<date>`; "New sheet" draws another. Print CSS as in 2.

### 3.2 Rules

- Pure and deterministic: the same slot and seed give the same questions; "again" draws another seed. Each question
  carries its technique id, exact answer and step text.
- Each technique owns its generator, with operand ranges that make the trick useful. Unique question text within a
  lesson; a sheet with fewer distinct questions than 100 repeats a reshuffle.
- Answers are integers, decimals or fractions. A typed answer is accepted by value (2/4 for 1/2, 0.50 for 0.5, comma or
  point); the shown answer is reduced. Fraction denominators <= 12.
- "Is the size right?" and "Round before calculating" are multiple choice (3 options); printed with letters.
- A review comes after every 4 techniques (every 5th slot), plus a final one. Lesson ids are stable (technique id or
  `review-<n>`); the order comes from the catalogue, so inserting a technique never loses progress. Unknown ids in
  storage are ignored. Counts are never hard-coded.
- Progress: `localStorage` key `lcs.mathTips.<childId>`, `{version: 1, lessons: {<id>: {bestAccuracy,
  bestAvgSeconds, stars}}}`. A read failure leaves only lesson 1 open; a write failure never breaks the page. It is
  part of the encrypted backup payload, not of the per-child export file.
- en and fr strings and technique texts ship together; mobile first, keyboard friendly (input + Enter), reduced motion.

### 3.3 Catalogue (authoritative order: id, stage, sheet grade 0 = K, target seconds override)

Default target seconds per stage 1..6: 6, 10, 8, 9, 12, 12.

```ts
  // Stage 1 - within 20
  ["count-on", 1, 0], ["doubles", 1, 0], ["near-doubles", 1, 0], ["make-10", 1, 0], ["add-9", 1, 0],
  ["add-8", 1, 0], ["bridge-10", 1, 0], ["subtract-by-adding-up", 1, 0], ["subtract-9-8", 1, 0],
  ["subtract-through-10", 1, 0],
  // Stage 2 - within 100, then 1 000
  ["add-sub-10", 2, 1], ["whole-tens", 2, 1], ["tens-then-ones", 2, 1], ["make-next-ten", 2, 1],
  ["make-100", 2, 1], ["reorder-make-tens", 2, 1], ["add-9-11-19-21", 2, 1], ["round-adjust-add", 2, 1],
  ["round-adjust-subtract", 2, 1], ["count-up-subtract", 2, 1], ["equal-change", 2, 1],
  ["doubles-two-digit", 2, 1],
  ["add-99-101", 2, 2, 14], ["add-in-parts-3", 2, 2, 18], ["add-left-to-right", 2, 2, 18],
  ["compensate-add-3", 2, 2, 14], ["subtract-99-101", 2, 2, 14], ["subtract-in-parts-3", 2, 2, 18],
  ["compensate-subtract-3", 2, 2, 14], ["subtract-from-round", 2, 2, 14],
  ["check-subtraction-adding", 2, 2, 14],
  // Stage 3 - multiplication
  ["times-0-1", 3, 2], ["times-10-100", 3, 2], ["times-2-4", 3, 2], ["times-20", 3, 2], ["times-5", 3, 2],
  ["times-9", 3, 2], ["times-3-6", 3, 2], ["times-7-8", 3, 2], ["times-8-double", 3, 2],
  ["times-11", 3, 3], ["times-12-15", 3, 3], ["multiples-of-ten", 3, 3], ["break-apart", 3, 3],
  ["halve-double", 3, 3], ["times-25", 3, 3], ["times-50", 3, 3], ["times-75", 3, 4],
  // Stage 4 - division
  ["div-10-100", 4, 3], ["div-2-4", 4, 3], ["missing-factor", 4, 3], ["divisibility-rules", 4, 3],
  ["div-5", 4, 4], ["div-8", 4, 4], ["div-20", 4, 4], ["div-25", 4, 4], ["div-50", 4, 4],
  ["break-apart-division", 4, 4], ["cancel-common-factors", 4, 5], ["partial-quotients", 4, 5, 12],
  ["check-division", 4, 4],
  // Stage 5 - signed numbers, percent, fractions, decimals
  ["add-negative", 5, 5], ["subtract-negative", 5, 5], ["signs-mul-div", 5, 5], ["percent-10-50-1", 5, 5],
  ["percent-5-20", 5, 5], ["percent-25-75", 5, 5], ["decimal-percent", 5, 5], ["decimal-tenths", 5, 5],
  ["decimal-shift", 5, 6], ["fraction-add-same", 5, 6, 14], ["fraction-of-number", 5, 6, 14],
  ["square-ending-5", 5, 6], ["times-99-big", 5, 6], ["near-100-products", 5, 6],
  ["fraction-multiply", 5, 6, 16], ["fraction-divide", 5, 6, 16], ["divide-decimals", 5, 6, 16],
  // Stage 6 - estimate and check
  ["order-of-operations", 6, 4, 12], ["round-before-calculating", 6, 5, 10], ["check-last-digit", 6, 5, 10],
  ["size-check", 6, 6, 10],
```

### 3.4 Tips and examples

### Stage 1 — Within 20 (sheet K)
| # | Technique | Tip | Example |
|---|---|---|---|
| 1 | Count on from the bigger number | start at the larger number, count the smaller | 3 + 8 → 8, 9, 10, 11 |
| 2 | Doubles | learn n + n to 10 + 10 | 7 + 7 = 14 |
| 3 | Near doubles | double, then ±1 | 7 + 8 = 7 + 7 + 1 |
| 4 | Make 10 | pairs that sum to 10 | 6 + 4, then + the rest |
| 5 | **review R1** | techniques 1–4 | |
| 6 | Add 9 | add 10, take away 1 | 6 + 9 = 6 + 10 − 1 |
| 7 | Add 8 | add 10, take away 2 | 5 + 8 = 5 + 10 − 2 |
| 8 | Bridge through 10 | split the second number to reach 10 first | 8 + 5 = 8 + 2 + 3 |
| 9 | Subtract by adding up | think "what do I add to the small number?" | 13 − 8 → 8 + 5 |
| 10 | **review R2** | techniques 1–9 | |
| 11 | Subtract 9 and 8 | take away 10, add back 1 (or 2) | 15 − 9 = 15 − 10 + 1 |
| 12 | Subtract through 10 | take away down to 10, then the rest | 15 − 7 = 15 − 5 − 2 |

### Stage 2 — Within 100 (sheet 1)
| # | Technique | Tip | Example |
|---|---|---|---|
| 13 | Add or subtract 10 | only the tens digit changes | 47 + 10 = 57 |
| 14 | Add or subtract whole tens | add the tens, keep the ones | 34 + 20 = 54 |
| 15 | **review R3** | techniques 1–14 | |
| 16 | Tens then ones | split the second number | 34 + 25 = 34 + 20 + 5 |
| 17 | Make the next ten | fill up to the next ten, then add the rest | 38 + 7 = 38 + 2 + 5 |
| 18 | Add 9, 11, 19, 21 | round to a ten, adjust | 45 + 19 = 45 + 20 − 1 |
| 19 | Round and adjust (add) | round one number to a ten, fix the gap | 47 + 28 = 47 + 30 − 2 |
| 20 | **review R4** | techniques 1–19 | |
| 21 | Round and adjust (subtract) | round the small number up, add the gap back | 73 − 29 = 73 − 30 + 1 |
| 22 | Count up to subtract | the difference between close numbers | 82 − 76 → 76 + 4 + 2 |
| 23 | Equal change | add or remove the same to both numbers | 83 − 47 = 86 − 50 |
| 24 | Doubles of 2-digit numbers | double the tens, double the ones | 2 × 35 = 60 + 10 |
| 25 | **review R5** | techniques 1–24 | |

### Stage 3 — Multiplication (sheet 2–3)
| # | Technique | Tip | Example |
|---|---|---|---|
| 26 | × 10 and × 100 | shift the digits | 36 × 10 = 360 |
| 27 | × 2 and × 4 | double (twice) | 4 × 17 = double 34 |
| 28 | × 5 | half of × 10 | 5 × 18 = 180 / 2 |
| 29 | × 9 | × 10 then take away one lot | 9 × 7 = 70 − 7 |
| 30 | **review R6** | techniques 1–29 | |
| 31 | × 3 and × 6 | double then one more / double the 3s | 6 × 7 = 2 × (3 × 7) |
| 32 | × 7 and × 8 | × 5 plus × 2 / double × 4 | 7 × 6 = 5 × 6 + 2 × 6 |
| 33 | × 11 | split the digits | 11 × 23 = 253 (2, 2+3, 3) |
| 34 | × 12 and × 15 | × 10 plus × 2 / plus half | 12 × 6 = 60 + 12 |
| 35 | **review R7** | techniques 1–34 | |
| 36 | Multiples of ten | multiply the digits, add the zeros | 30 × 4 = 3 × 4 × 10 |
| 37 | Break apart | distribute over tens and ones | 14 × 6 = 10 × 6 + 4 × 6 |
| 38 | Halve and double | halve one, double the other | 16 × 5 = 8 × 10 |
| 39 | × 25 | quarter of × 100 | 25 × 12 = 1200 / 4 |
| 40 | **review R8** | techniques 1–39 | |

### Stage 4 — Division (sheet 3–4)
| # | Technique | Tip | Example |
|---|---|---|---|
| 41 | ÷ 10 and ÷ 100 | shift the digits back | 460 / 10 = 46 |
| 42 | ÷ 2 and ÷ 4 | halve (twice) | 36 / 4 = 18 / 2 |
| 43 | Division as missing factor | "what × divisor = number?" | 56 / 7 → 7 × ? = 56 |
| 44 | Divisibility rules | last digit / digit sum shows 2, 5, 10, 3, 9 | 72: 7 + 2 = 9 → ÷ 9 |
| 45 | **review R9** | techniques 1–44 | |
| 46 | ÷ 5 | double, then ÷ 10 | 85 / 5 = 170 / 10 |
| 47 | Break apart (division) | split the number into easy parts | 84 / 4 = 80 / 4 + 4 / 4 |

### Stage 5 — Signed numbers, percent, decimals (sheet 5–6)
| # | Technique | Tip | Example |
|---|---|---|---|
| 48 | Adding a negative | same as subtracting | 9 + (−4) = 9 − 4 |
| 49 | Subtracting a negative | same as adding | 9 − (−4) = 9 + 4 |
| 50 | **review R10** | techniques 1–49 | |
| 51 | Signs in × and ÷ | same signs → +, different → − | (−3) × (−4) = 12 |
| 52 | 10 %, 50 %, 1 % | ÷ 10, ÷ 2, ÷ 100 | 10 % of 70 = 7 |
| 53 | 25 % and 75 % | halve twice (then × 3) | 25 % of 48 = 12 |
| 54 | Decimals: add/subtract tenths | line up the place values | 2.5 + 0.7 = 3.2 |
| 55 | **review R11** | techniques 1–54 | |
| 56 | × and ÷ by 10, 100 (decimals) | the point moves | 3.4 × 10 = 34 |
| 57 | Square a number ending in 5 | n × (n + 1) then 25 | 35² → 3 × 4 = 12, then 25 → 1225 |
| 58 | × 9 / × 99 for big numbers | × 100 minus one lot | 99 × 7 = 700 − 7 |
| 59 | Near-100 products | round to 100, adjust | 98 × 6 = 600 − 12 |
| 60 | **review R12** | techniques 1–59 (final) | |

### Added to stage 2 — within 100 to 1000 (sheet 1–2)
| Technique | Tip | Example |
|---|---|---|
| Make 100 | find the partner to 100, then the rest | 38 + 27 → 38 + 62 = 100 (pairs to 100) |
| Reorder to make tens | swap and group so two numbers make 10 or 100 | 27 + 73 + 46 = 100 + 46 |
| Add 99 / add 101 | add 100, adjust by 1 | 245 + 99 = 245 + 100 − 1 |
| Add in parts (3-digit) | hundreds, then tens, then ones | 326 + 145 = 326 + 100 + 40 + 5 |
| Add left to right | same idea, written as one running total | 326 + 145 → 426 → 466 → 471 |
| Compensate (3-digit add) | round to a friendly number, fix the gap | 398 + 27 = 400 + 27 − 2 |
| Subtract 99 / 101 | subtract 100, adjust by 1 | 500 − 99 = 500 − 100 + 1 |
| Subtract in parts (3-digit) | take hundreds, tens, ones one by one | 684 − 237 = 684 − 200 − 30 − 7 |
| Compensate (3-digit subtract) | round the small number, give back the gap | 725 − 198 = 725 − 200 + 2 |
| Subtract from a round number | 9s complement: each digit to 9, last to 10 | 1 000 − 638 = 362 |
| Check subtraction by adding | add the answer back to verify | 846 − 279 = 567 → 567 + 279 = 846 |

### Added to stage 3 — Multiplication (sheet 2–4)
| Technique | Tip | Example |
|---|---|---|
| × 0 and × 1 | zero kills, one keeps | 47 × 0 = 0, 47 × 1 = 47 |
| × 20 | × 2 then × 10 | 35 × 20 = 70 × 10 |
| × 50 | × 100 then halve | 36 × 50 = 3 600 / 2 |
| × 75 | × 3 then × 25 (or ¾ of × 100) | 12 × 75 = 900 |
| × 8 (double three times) | keep as its own check of 32 | 15 × 8 = 30, 60, 120 |

### Added to stage 4 — Division (sheet 3–5)
| Technique | Tip | Example |
|---|---|---|
| ÷ 8 | halve three times | 96 / 8 = 48, 24, 12 |
| ÷ 20 | ÷ 2 then ÷ 10 | 260 / 20 = 130 / 10 |
| ÷ 25 | × 4 then ÷ 100 | 350 / 25 = 1 400 / 100 |
| ÷ 50 | × 2 then ÷ 100 | 450 / 50 = 900 / 100 |
| Cancel common factors | divide both by the same number | 360 / 24 = 30 / 2 |
| Partial quotients | peel off easy chunks | 875 / 25 = 800/25 + 75/25 |
| Check division by multiplying | quotient × divisor = number | 144 / 12 = 12 → 12 × 12 |

### Added to stage 5 — Percent, fractions, decimals (sheet 5–6)
| Technique | Tip | Example |
|---|---|---|
| 5 % and 20 % | 10 % then halve / double | 5 % of 80 = 8 / 2 |
| Decimal ↔ percent | × 100 / ÷ 100 (the point moves two places) | 0.35 = 35 % |
| Add same-denominator fractions | add the numerators, keep the denominator | 3/8 + 2/8 = 5/8 |
| Fraction of a number | divide by the denominator, times the numerator | 3/4 of 24 = 18 |
| Multiply fractions | numerators × numerators, denominators × denominators; cancel first | 2/3 × 3/4 = 1/2 |
| Divide by a fraction | multiply by the reciprocal | 3 ÷ 1/2 = 3 × 2 |
| Divide decimals | move the point the same in both numbers | 4.8 ÷ 0.6 = 48 ÷ 6 |

### Stage 6 — Estimate and check (sheet 4–6)
| Technique | Tip | Example |
|---|---|---|
| Round before calculating | round to friendly numbers | 49 × 21 ≈ 50 × 20 = 1 000 |
| Is the size right? | sanity-check the answer's size (pick the sensible one of three) | 598 / 6 ≈ 100 |
| Check the last digit | last digit of a product comes from last digits | 47 × 36 ends in 2 |
| Order of operations | brackets, then × ÷, then + − | 4 + 3 × 2 = 10 |

Estimation questions are multiple choice (3 options, the sensible one) because the exact answer is not the goal;
every other technique keeps typed answers.

## 4. Out of scope

Adaptive difficulty inside a lesson, leaderboards, saving drill history, a combined sheet of chosen techniques,
server-side PDF, unlike-denominator addition, mixed numbers, exponents, algebra, levels beyond 6.
