# Mastery and Scoring

**Status**: implemented. Two capabilities (per-topic grade derivation, daily practice plan) are built and tested as libraries but not wired into any screen; they are marked *library-only* below.
**Sources**: specs/003-mastery-engine, 005-daily-practice, 009-v1-app-shell (scoring/timer parts only), 016-advancement-report-table, 017-baseline-mastery-tracking, 018-question-timeouts, 019-per-topic-grade-progression, 024-syllabus-competency-score, 048-syllabus-progress-score, 054-per-activity-scores.

## 1. Purpose and scope

A child answers practice questions. Each answer (or timeout) becomes one immutable **mastery signal**. Everything else - grade mastery, competency mastery, pass status, score fractions, activity and skill scores, report tables, progress percentages - is **derived on demand** from the signal history by pure, deterministic functions. Nothing derived is ever stored. Parents and children see a trustworthy "Passed / Not yet" status per skill, a score, and per-grade progression; an absent or stuck child cannot silently inflate or deflate results.

In scope: the signal shape; mastery/score formulas and thresholds; the practice-session loop (10 questions, 30 s timeout, absence prompt, feedback, mixed sessions); the places scores are displayed (syllabus rows, activity rows, practice screen, progress stats, advancement report table); library-only topic-grade and daily-plan functions.

Out of scope (other domains): how signals are persisted (IndexedDB schema, export/import, profiles - see profiles-and-persistence), question generation and activity plugins, navigation/URLs, syllabus content authoring, pre-school content (see preschool).

## 2. User scenarios and acceptance criteria

**S1 - Practising a session.** Child opens an activity at a grade and gets 10 questions.
- Each question shows a 30 s countdown (bar + whole seconds) from the moment it appears.
- Submitting gives immediate "Correct!" or "Not quite — the answer was X." feedback, held 1200 ms (or longer if the question needs it, e.g. an animation), then the next question appears with a fresh 30 s countdown. After question 10 the session ends with a summary `{correct, total: 10}`; timeouts count as not correct.
- Each answer appends exactly one signal.

**S2 - Time runs out.** At 0 s the input is disabled, a wrong signal with `endReason: "timeout"` and `timeMs: 30000` is recorded, "Time's up! The answer was X." is shown, and an alert dialog "Are you still here?" / button "I'm here!" appears. The next question does not appear until the child presses it. A submission arriving after timeout is ignored.

**S3 - Seeing progress on the Syllabus tab.** Each tracked skill row shows exactly one status, Passed or Not yet, plus a score percentage and `correct/total` fraction when scoring data exists. An info popover explains the weighted calculation. Reference-only rows (no tracked competency/activity) show status "Reference" and no score.

**S4 - Per-activity score.** Each activity under a skill shows its own status and score (e.g. 17/20). An activity never played shows "Not yet" with no score (never "0/0"). Score on the practice screen updates after every answer.

**S5 - Subject / topic progress.** Subject card, topic tiles and topic header show "N passed", "N to do", total skill count, a percentage and a bar, all computed the same way.

**S6 - Advancement report.** A parent sees a table of attempted skills with one percentage column per grade (G1..Gn). Grades without enough attempts are blank ("-").

**S7 - Mixed session.** Child ticks several activities; one 10-question session mixes them, each question generated at its own selected grade.

**S8 - Pre-school tier.** The baseline tier (labelled "P"; later "K" in some copy) is tracked exactly like Grade 1+ skills.

Acceptance of the formulas is expressed as functional requirements below; all must be reproducible from the signal log alone.

## 3. Entities and data shapes

### 3.1 MasterySignal (package plugin-engine)
| Field | Type | Notes |
|---|---|---|
| competencyId | string | Competency.id the question belongs to |
| grade | number | internal grade 1..competency.gradeCount the question was generated at |
| correct | boolean | result of the plugin's validateAnswer; false for timeout |
| timeMs | number | elapsed ms for the question; 30000 for a timeout |
| timestamp | number | epoch ms when recorded |
| questionId | string | Question.id; prefixed `${pluginId}-` |
| endReason | optional `"correct" \| "wrong-answer" \| "timeout"` | absent on old records |
| correctAnswer | number \| string | |
| submittedAnswer | number \| string | `""` for a timeout |
| activityKey | optional string | ExerciseDefinition.key answered in; absent on pre-054 records |

Rules: append-only; old records without `endReason`/`activityKey`/answers read without error; pre-rename records with `tier` instead of `grade` are migrated idempotently on read (`tier` -> `grade`). The stored answer record (progress store `recordAnswer`) carries the same data with field names `timeTakenMs` and an extra denormalised `subjectId` (taken from the exercise's primary competency), plus `childId`.

### 3.2 Derived types (package mastery-engine)
- `GradeMastery { competencyId, grade, percentage: number | "not-started", attemptsConsidered: number, mastered: boolean }` - `mastered` is true only when percentage is a number >= 80.
- `CompetencyMastery { competencyId, percentage: number, grades: GradeMastery[] }` (one entry per grade 1..gradeCount, ordered).
- `MasteryFraction { grade, status: "passed" | "not-yet", correct, total }`.
- `ActivityScore { activityKey, correct, total, percentage, status }`.
- `SkillScore { percentage, status }`.
- `CompetencyGradeScore = { status: "not-evaluable" } | { status: "evaluable", score, attemptsConsidered }`.

### 3.3 Competency scoring inputs (competency-model)
`Competency.scoreInputs?: { kind: "activity" | "competency"; id: string; weight?: number }[]`. Validation: a present `weight` must be > 0 (error `invalid-score-input-weight`). Omitted/empty means "not evaluable".

### 3.4 Exercise (activity) definition fields used here
`key` (activityKey), `pluginId`, `competency` (primary, with `subjectId`), `competencies[]`, `label`, optional `weight`, `createMasterySignal(raw, correct, timeMs, timestamp, submittedAnswer, endReason?) -> MasterySignal`.

### 3.5 Constants
| Name | Value | Location |
|---|---|---|
| MASTERY_THRESHOLD | 80 (%) | mastery-engine grade-mastery.ts |
| FAST_PASS_ATTEMPTS | 20 | same |
| ROLLING_WINDOW | 50 | same |
| WEAK_THRESHOLD | 50 (%) | topic-grade.ts |
| SESSION_LENGTH | 10 | practiceSession.ts, mixedSession.ts |
| QUESTION_TIMEOUT_MS | 30000 | practiceSession.ts |
| feedback hold | 1200 ms default | usePracticeSession |
| countdown tick | 100 ms; displayed seconds = `max(0, 30 - floor(elapsed/1000))` | usePracticeSession |
All thresholds are provisional but live in one place each.

## 4. Functional requirements

### 4.1 Signals
- **FR-MAST-001** Exactly one signal per answered or timed-out question, built by the exercise's `createMasterySignal` and validated by the question's originating plugin (matched by question id prefix `${pluginId}-` against the session's selections; falls back to the first selection if none matches). The signal is tagged with the exercise key as `activityKey`.
- **FR-MAST-002** `endReason` is `correct`, `wrong-answer` or `timeout`; a timeout is never conflated with a wrong submission.
- **FR-MAST-003** Legacy signals missing optional fields remain readable. A signal without `activityKey` counts for the competency's default activity (the first registered exercise that lists the competency).
- **FR-MAST-004** `tier` -> `grade` migration is idempotent. `activityKey` survives export/import; exports without it still import.
- **FR-MAST-005** Persisting is two-fold: the signal is added to an in-memory progress cache (so readers see it immediately) and written fire-and-forget to the IndexedDB progress store. A failing/unavailable store write is swallowed; it never blocks or crashes the practice loop (the app separately warns "Progress may not be saved on this device right now").

### 4.2 Grade mastery (per competency + internal grade)
- **FR-MAST-010** `computeGradeMastery(signals, competencyId, grade)`: filter to that pair, sort ascending by `timestamp`.
  1. n < 20 -> `{percentage: "not-started", attemptsConsidered: n, mastered: false}`.
  2. Else fast-pass window = last 20; if its correct% >= 80 -> `{percentage: that%, attemptsConsidered: 20, mastered: true}`.
  3. Else rolling window = last min(n, 50); `{percentage: window%, attemptsConsidered: window length, mastered: window% >= 80}`.
  Correct% = correct / window length * 100 (no rounding in the engine).
- **FR-MAST-011** `computeCompetencyMastery`: percentage = mean over grades 1..gradeCount of each grade's percentage, "not-started" counted as 0; returns all grade entries.
- **FR-MAST-012** `rankWeakestCompetencies(masteries)` returns a new array sorted ascending by percentage; input not mutated.
- **FR-MAST-013** Deterministic and order-independent in the input array; no decay/forgetting; speed (`timeMs`) does not affect mastery.

### 4.3 Pass status and fraction
- **FR-MAST-020** A tracked row has exactly one status, **Passed** or **Not yet** (icon check / hollow circle). Passed is recomputed each time and can revert; it is never a permanent award.
- **FR-MAST-021** `computeMasteryFraction(signals, competency)`: compute every grade 1..gradeCount; the lowest grade with `mastered` wins -> `{grade, status: "passed", correct, total}`; else the highest grade whose percentage is not "not-started" wins -> `status: "not-yet"`; else undefined. `total = attemptsConsidered`, `correct = round(percentage/100 * total)`. A sub-20-attempt ratio is never exposed.
- **FR-MAST-022** `computeActivityScore(signals, competency, activityKey, {isDefaultActivity})`: restrict signals to those with `activityKey === key`, plus untagged ones only when `isDefaultActivity`; run `computeMasteryFraction` on that subset. Undefined if no fraction (fewer than 20 attempts in every grade of the activity); otherwise `{activityKey, correct, total, percentage = correct/total*100 (0 if total 0), status}`.
- **FR-MAST-023** `computeSkillScore(activities: {score: ActivityScore | undefined, weight}[])`: undefined when the list is empty or no activity has a score. Otherwise `percentage = sum(w * (score?.percentage ?? 0)) / sum(w)`, where an unplayed activity (undefined score, including one still under 20 attempts) counts as 0% but keeps its weight, and a weight that is not finite or <= 0 counts as 1. `status = percentage >= 80 ? "passed" : "not-yet"`.
- **FR-MAST-024** Weights come from content (`ExerciseDefinition.weight`, via `activityWeight`: finite and > 0 else 1), meant to be proportional to the size of the activity's range. Actual values today: only the two pre-school count-in-order activities set one, in `subjects/mathematics/packages/syllabus-content-p/src/index.ts` (`WEIGHTS`, keyed by plugin id): `preschool-count-in-order-5` = 1 ("1 to 5") and `preschool-count-in-order-10` = 2 ("1 to 10"), so that skill = (1*s5 + 2*s10)/3 (e.g. 100% and 40% -> 60%; 0% and 100% -> about 67%). Every other activity in the mathematics repo has no weight and therefore weighs 1 (equal weighting). A single-activity skill equals that activity's score. (Other `weight` fields in the mathematics repo are object weights inside question banks, unrelated.)
- **FR-MAST-025** Row status and score are both derived from the same `computeSkillScore`, so status and displayed score can never disagree. For a row, `score.correct` / `score.total` are the sums of its activities' own correct/total; `score.percentage` is the weighted skill percentage. Used by both competency-backed syllabus rows (activities = every registered exercise listing the competency; default activity = first in registry order) and detailed-syllabus skills (activities = the skill's built exercise keys; skills with no built activity are "Reference" rows: no status, no score, count toward total only).
- **FR-MAST-026** `computeCompetencyGradeScore(signals, competency, grade, allCompetencies)` (spec 024, library): weighted mean of `scoreInputs` where each input scores via `computeGradeMastery` (activity input: its `id` used as a competency id; "not-started" -> 0) or recursively on the referenced competency (unknown id or "not-evaluable" -> 0). Missing weight = 1. No inputs -> `{status:"not-evaluable"}`. Returns `attemptsConsidered` as the sum of contributing attempts. Cycles are rejected by content validation, not guarded at runtime. Weights/combination are provisional.

### 4.4 Aggregation and display
- **FR-MAST-030** `ProgressCounts {passed, notYet, total, scoreSum}`: `passed`/`notYet` count rows whose statusLabel is "Passed"/"Not yet"; `total` counts all rows including Reference; `scoreSum` sums each row's percentage (`score.percentage`, else correct/total*100, else 0 for no score). Progress % = `round(scoreSum / total)`, 0 if total 0. Counts are additive across topics/subjects (`addProgress`) and the same readout (`ProgressStats`: "N passed", "N to do", skill count, percent, bar) is used on the subject card, topic tiles and topic header.
- **FR-MAST-031** The Syllabus tab, Activities tab and practice screen show the same status text and score from the same functions, in English and French. The practice screen shows the current activity's `ActivityScore` and recomputes after every answer/timeout (including the freshly added signal). Browsing another grade's syllabus is read-only.
- **FR-MAST-032** Skill score is shown as a percentage (`{n}%` en, `{n} %` fr) with a fraction option (`"{correct}/{total}"`). An info control with aria-label "How the score for "X" is calculated" opens a popover: title, intro ("Progress is the average of the activities below, each counted by its weight. An activity not started yet counts as 0%."), and one line per activity "label: weight W, score" where unplayed shows "not started".

### 4.5 Timeouts and absence
- **FR-MAST-040** Every question has a 30 s limit - one constant for all activities and grades (per-activity/per-grade timing is not implemented).
- **FR-MAST-041** The countdown gauge (`aria-hidden` bar, width = remaining/30) and numeric seconds are visible from the moment the question shows; the number carries aria-label "N seconds remaining". The countdown starts with no pre-delay.
- **FR-MAST-042** At 0, input is disabled; a wrong signal is recorded with `endReason: "timeout"`, `timeMs: 30000`, `submittedAnswer: ""`; feedback "Time's up! The answer was X." is shown. Submissions after that are ignored (`feedback !== null` guard). No server is involved; the client timeout is canonical.
- **FR-MAST-043** After a timeout the session does not auto-advance: a `role="alertdialog"` with the text "Are you still here?" and an autofocused "I'm here!" button must be confirmed; confirming advances (or completes the session if it was question 10) and resets the countdown to 30.
- **FR-MAST-044** Answer feedback after a submission is not interactive; after the hold (>= 1200 ms) the session auto-advances.

### 4.6 Session shape
- **FR-MAST-050** A session is exactly 10 questions, one attempt each. `advanceState` moves to the next index with a fresh `questionStartedAt`, or signals completion after the 10th.
- **FR-MAST-051** `composeMixedSession(selections: {exerciseKey, grade}[], seed)`: throws if selections are empty, contain duplicate exerciseKeys, or none matches a currently loaded exercise. Selections are re-ordered into the exercise registry's fixed order; the 10 slots are allocated round-robin (one per selection per pass) so no selection gets 0 and the remainder goes to earlier selections; each selection generates its questions at its own grade; questions are interleaved with a seeded PRNG (mulberry32), deterministic for a given seed. A single selection behaves as a plain session.

### 4.7 Baseline tier
- **FR-MAST-060** The pre-school/baseline tier ("P") is a first-class tracked grade tier below Grade 1: its competencies are practicable, emit signals, get scores and appear in reports like G1+. Baseline and same-topic G1 skills are independent and can be practised in parallel. The grade indicator shows "P" for it and "Grade N" otherwise.

### 4.8 Advancement report table
- **FR-MAST-070** `deriveSkillTableRows(competencies, mastery[], lang)` yields one row per competency having at least one grade with a numeric percentage (all-"not-started" competencies omitted). Row = `{competencyId, subjectLabel (translated "Mathematics"), skillLabel (translated exercise/competency label, falling back to the competency id), grades: [{grade, percentage | null}]}`; "not-started" becomes `null`.
- **FR-MAST-071** `SkillMasteryTable` renders a `<table>` (aria-label from i18n) with columns Subject, Skill, then G1..Gmax (max grade count across rows). Cell = `round(percentage)%`, or "-" (em dash) for null/missing - never 0%. It uses the same engine output as everywhere, so it updates as practice is recorded. (This is a per-grade mastery percentage, a different number from the skill score of 4.3.)

### 4.9 Library-only capabilities
- **FR-MAST-080** `deriveTopicGrade(signals, competency, schoolGradeFloor)`: gradeCount <= 1 -> 1. No signals for the competency -> floor clamped to [1, gradeCount]. Else take the grade of the most recent signal (by timestamp) and its `computeGradeMastery`: "not-started" -> same grade; >= 80 -> min(grade+1, gradeCount); < 50 -> max(grade-1, 1); 50..79 -> same. Pure, nothing stored. Not used by any screen: session difficulty follows the grade the child opens the activity from; `TopicMasteryTags` exists but is not rendered.
- **FR-MAST-081** `generateDailySession(competencyId, mastery, {forcedGrade?})`: returns exactly 5 blocks of `{competencyId, grade, questionCount: 10}` (50 questions). Throws on empty `mastery.grades` or a `forcedGrade` that is not an integer in 1..gradeCount. Current grade = forcedGrade, else the lowest non-mastered grade, else the top grade. Blocks 1-3 are at the current grade. The two swing blocks depend on the current grade's mastery: not-started -> both previous; mastered -> both next; attempted-but-unmastered -> one next, one previous. A target below 1 becomes the current grade; above gradeCount becomes current-1. Pure, persists nothing; no screen uses it.

## 5. Interfaces

- `@learncoreskills/mastery-engine` exports: `computeGradeMastery`, `computeCompetencyMastery`, `computeMasteryFraction`, `computeActivityScore`, `computeSkillScore`, `computeCompetencyGradeScore`, `rankWeakestCompetencies`, `deriveTopicGrade`, constants `MASTERY_THRESHOLD`, `FAST_PASS_ATTEMPTS`, `ROLLING_WINDOW`, `WEAK_THRESHOLD`, and the types above. All pure (no Date.now, randomness or I/O).
- `@learncoreskills/daily-practice`: `generateDailySession`, types `DailySession`, `DailySessionBlock`, `GenerateDailySessionOptions`.
- `usePracticeSession({childId, selections, onComplete(summary), feedbackDelayMs=1200, feedbackDelayFor?, lang})` returns `{question, exerciseLabel, currentIndex, sessionLength, secondsRemaining, feedback, correctAnswerDisplay, score, submitAnswer, awaitingPresence, continueAfterTimeout}`. The hook is a thin React adapter; decisions live in `domain/session/practiceSession.ts` (`submitAnswer`, `recordTimeout`, `advanceState`, `resolveExerciseForQuestion`). The hook must not import storage directly. `correctAnswerDisplay` is the raw value for equation questions or the matching option label (never a bare option id) for choice questions, localised to `lang`.

## 6. UI behaviour and copy (en / fr)

| Key | en | fr |
|---|---|---|
| practiceSession.answerAriaLabel | answer | réponse |
| practiceSession.answerOptionsAriaLabel | answer options | options de réponse |
| practiceSession.submit | Submit | Valider |
| practiceSession.correctFeedback | Correct! | Correct ! |
| practiceSession.incorrectFeedback({correctAnswer}) | Not quite — the answer was {correctAnswer}. | Pas tout à fait — la réponse était {correctAnswer}. |
| practiceSession.timeoutFeedback({correctAnswer}) | Time's up! The answer was {correctAnswer}. | Temps écoulé ! La réponse était {correctAnswer}. |
| practiceSession.stillHerePrompt | Are you still here? | Es-tu toujours là ? |
| practiceSession.stillHereButton | I'm here! | Je suis là ! |
| practiceSession.progressLabel({current,total}) | Question {current} of {total} | Question {current} sur {total} |
| practiceSession.gradeIndicator({grade}) | P -> "P"; else "Grade {grade}" | P -> "Maternelle"; else "Niveau {grade}" |
| practiceSession.secondsRemainingAriaLabel({seconds}) | {seconds} seconds remaining | {seconds} secondes restantes |
| syllabusView.status.passed / notYet / reference | Passed / Not yet / Reference | Réussi / Pas encore / Référence |
| subjectPage.filterPassed / filterNotYet | Passed / Not yet | Réussis / Pas encore |
| progressStats.passed({count}) | {count} passed | {count} réussie (count = 1) / {count} réussies |
| progressStats.notYet({count}) | {count} to do | {count} à faire |
| subjectPage.topicSkillCount({count}) | {count} skill / skills | {count} compétence / compétences |
| syllabusView.passedTotal({passed,total}) | {passed} of {total} passed | {passed} sur {total} réussies |
| syllabusView.scoreFraction({correct,total}) | {correct}/{total} | {correct}/{total} |
| syllabusView.scorePercent({percent}) | {percent}% | {percent} % |
| syllabusView.scoreInfoAriaLabel({label}) | How the score for "{label}" is calculated | Comment le score de « {label} » est calculé |
| syllabusView.scoreInfoTitle | How this score is calculated | Comment ce score est calculé |
| syllabusView.scoreInfoIntro | Progress is the average of the activities below, each counted by its weight. An activity not started yet counts as 0%. | La progression est la moyenne des activités ci-dessous, chacune comptée selon son poids. Une activité pas encore commencée compte pour 0 %. |
| syllabusView.scoreInfoRow({label,weight,score}) | {label}: weight {weight}, {score} | {label} : poids {weight}, {score} |
| syllabusView.scoreInfoNotStarted | not started | pas commencée |
| skillMasteryTable.ariaLabel | Skill mastery by grade | Maîtrise des compétences par niveau |
| skillMasteryTable.subjectHeader | Subject | Matière |
| skillMasteryTable.skillHeader | Skill | Compétence |

Status labels live in `i18n/contentStrings.ts`; the rest in `i18n/strings.ts`. The report's grade columns are headed "G1".."Gn".

Rules: all user-visible strings exist in both en and fr (French uses a space before % and "?" "!" etc.); emojis in feedback are `aria-hidden`; status labels internal values are "Passed", "Not yet", "Reference" and are translated at render. Skill/exercise names in the report are resolved through the content-string resolver by language.

## 7. Edge cases

- Under 20 attempts at a grade: that grade is "not-started" everywhere and contributes 0 to competency mastery; an activity under 20 attempts has no score and counts as 0% (weight kept) in the skill score, so a skill with some activities played shows a low percentage but a skill with none played shows no score at all.
- Attempts accumulate per (competency, grade): practising grade 2 never counts for grade 1. A mastered lower grade wins the fraction even if a higher grade is also attempted.
- Passed can revert: a later run of wrong answers drops the last-20 and last-50 windows below 80.
- Fast pass and rolling window: a child who recently got >= 16/20 passes even if their 50-window average is lower.
- `correct` in the fraction is rounded, so the fraction can differ from the raw count by rounding only on rolling-window results.
- Reference rows count toward `total` but not toward passed/not-yet and add 0 to `scoreSum`.
- Activities answered from a different skill's page ("reuse" links) still score against the activity's own competency.
- Empty or duplicate session selections throw; an empty live exercise registry throws rather than looping.
- Storage failures are non-fatal; the signal still lands in the in-memory cache for the session.
- Late input after timeout and double submissions are ignored.

## 7a. Additional rules from the source specs

- A competency never attempted reports every grade "not-started" and competency mastery 0 (not undefined). A grade with 5..19 attempts is still "not-started" (the old v1 rule of showing a percentage from 5 attempts is gone).
- Closing a session mid-way keeps every signal already recorded; there is no forced completion. Switching the active child mid-session does not reassign recorded signals; the practice screen resets for the newly active child. A paused/resumed session gives the current question a fresh 30 s countdown.
- A competency with no `scoreInputs` and no activities still renders (as "Not yet", no score) and never errors or shows "Passed". A grade with no competencies shows an empty labelled state and grade navigation still works. Syllabus grade controls are disabled/hidden at the lowest and highest grade; with no school grade set the view opens at the lowest grade (baseline where present). Clicking a row at any browsed grade starts the normal practice flow at that grade and never changes the child's school grade.
- A competency with attempts at several grades, none mastered, shows the highest attempted grade's fraction. An activity covering several competencies shows the score for the competency being practised, not a combination.
- Elapsed time must not become negative or absurd if the device clock jumps (a defensive floor/cap is acceptable). Stored answer records written before `timeTakenMs`/`activityKey` existed are read without error and are not backfilled.
- Only one pass gate exists: the 80% / 20-then-50 rule replaced every older threshold (including radar charts and progress displays); no second differently-tuned gate may be introduced.
- Baseline tier: single internal level (`gradeCount` 1), so one score and never adapted. Baseline skills with a similar Grade 1 counterpart stay distinct competencies. One correct answer or a short streak cannot yield high mastery (20-attempt minimum). Non-numeric answers (shape taps, which-group-has-more, option ids) are recorded and scored identically to numeric ones; a choice question's submitted value is the option id, and feedback shows the option label. The pre-school skills are grouped into six practicable modules (counting-quantities, concrete-addition-subtraction, direct-comparison, calendar-time-basics, shape-recognition, positional-language). `Competency.targetGrade` is "P" | 1..5 and a child's `currentGrade` may be "P".
- Library-only topic grade: a never-attempted topic starts at the school-grade floor (a "P" or unset school grade means Grade 1 for multi-grade topics); changing the school grade later affects only never-attempted topics; the grade never changes mid-session; it holds at floor and ceiling.
- Library-only daily plan: with nothing attempted, Grade 1's mastery is "not-started", so both swing blocks target the previous grade (0), which is redirected to the current grade; the plan is therefore five blocks at Grade 1. The plan is regenerated on demand and never persisted (the original spec keyed it by calendar date).
- Reports: a grade with 20..49 attempts computes its percentage over all attempts so far (50 is a cap, not a requirement). Grade columns exist only up to a skill's `gradeCount`; the table must not assume five grades.
- Spec vs code: spec 024 described `activity` score inputs as resolved by exercise key; the code uses the input `id` as a competency id in `computeGradeMastery`. Code wins. Spec 018's per-exercise/per-grade timeout config was never built.

## 8. Key decisions and rationale

- Derive, never store: guarantees status and scores cannot drift from the history; makes re-tuning thresholds retroactive.
- 20 attempts / 80% / 50 rolling window replaced the original 5 attempts / 90%: 5 was too noisy, 20 gives a credible sample; the fast pass rewards a strong recent run while the 50 window lets a longer steady record also pass.
- A partial ratio below 20 attempts is hidden so a child does not see "2/3 Not yet" noise.
- Per-activity scores with weights replace whole-skill fractions so each activity is visible, rewards completing all of a skill's activities, and keeps old untagged answers attributed to the default activity rather than lost.
- Pass status derives from the same weighted score as the displayed percentage so they cannot disagree.
- Timeout is a distinct end reason and is canonical client-side; the "are you still here" gate (added after the original spec) stops an absent child from burning through a session. Earlier "silent/no visible timer" rules are superseded by the visible countdown.
- Timeout fixed at 30 s for all activities and grades for simplicity; configurable timing was a goal, not built.
- Signals written fire-and-forget so the practice loop is never blocked by storage latency.
- Topic-grade derivation and the daily plan are retained as pure libraries because the UI chose explicit grade entry from the syllabus/activity pages instead of auto-adapted grades; they can be adopted without changing the engine.
- Baseline tier is just another grade tier so no special-case scoring code exists.

## 9. Code map

- Engine: `app/packages/core/mastery-engine/src/{grade-mastery,competency-mastery,mastery-fraction,activity-score,skill-score,competency-score,topic-grade,rank,types,index}.ts`
- Daily plan: `app/packages/core/daily-practice/src/{daily-session,types,index}.ts`
- Signal type: `app/packages/core/plugin-engine/src/types.ts` (`MasterySignal`)
- scoreInputs type and validation: `app/packages/core/competency-model/src/{types,validate}.ts`
- Persistence + legacy migration: `app/packages/core/progress-store/src/` (`recordAnswer`, `migrate-from-local-storage.ts`); in-memory cache `app/apps/web/src/storage/progressCache.ts`
- Session: `app/apps/web/src/domain/session/{practiceSession,mixedSession,exerciseRegistry}.ts`, `app/apps/web/src/hooks/usePracticeSession.ts`, `app/apps/web/src/components/PracticeSession.tsx`
- Syllabus scoring: `app/apps/web/src/domain/curriculum/{syllabus,subjectSyllabus,progress}.ts`; `app/apps/web/src/components/ProgressStats.tsx`
- Report: `app/apps/web/src/report/skillTable.ts`, `app/apps/web/src/components/parent/{SkillMasteryTable,AdvancementReport}.tsx`
- Not rendered: `app/apps/web/src/components/TopicMasteryTags.tsx`
- Strings: `app/apps/web/src/i18n/strings.ts` (`practiceSession.*`, `progressStats.*`, `syllabusView.score*`, `skillMasteryTable.*`)
- Activity weights and competency `scoreInputs`: `subjects/mathematics/packages/syllabus-content-*/src/` (and activity definitions)
