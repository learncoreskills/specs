---
name: "topic-level-workflow"
description: "Run the full review for one level and topic (e.g. maternelle + Valeur de position): syllabus grade-fit check, title proposals, topic-specific intro text, activity design per skill, then one new spec. Use once per level/topic pair."
argument-hint: "<level> <topic>, e.g. K PV (level: K, G1..G6; topic: NS, PV, OP, FL, NT, FR, RP, ALG, MEA, TIM, MON, GEO, POS, DAT, PRB, PSR)"
user-invocable: true
disable-model-invocation: false
---

Orchestrate the review of one topic at one level. You route and write the files; the agents judge.
Models: Haiku for competency-coverage-auditor (grade-fit mode) and mechanical steps, Sonnet for activity-designer.
Work on `main`, no branches (see the memory rule). Briefs to agents name exact ids and paths; never paste files.

## Inputs

- `level` (K, G1..G6) and `topic` (2-letter code, e.g. PV).
- Skill ids: `<LEVEL>-<TOPIC>-<n>` (e.g. `K-PV-1`). Neighbouring levels: the level below and above.
- Sources:
  - Syllabus markdown (source of truth for the generator): `specs/docs/syllabus-detailed/<LEVEL>.md`.
  - French skill text: `subjects/mathematics/src/syllabus/fr/<LEVEL>.json` (must match the markdown).
  - Generated output: `subjects/mathematics/src/syllabus/syllabus.generated.json` (never hand-edit).
  - Intro text: `app/apps/web/src/content/intro/{en,fr}/`.

## Step 1 — Grade-fit check (competency-coverage-auditor, grade-fit mode, haiku)

One call. Brief: the topic id, the level, and the skill ids of the level plus the neighbouring level's first and last skills of the same topic. Ask for:
- grade fit per skill (keep / move up / move down, with reason);
- duplicates and gaps across the levels (name the ids);
- plain bilingual titles (EN and FR, max 8 words), describing the skill, not an activity.

Relay the verdict. Do not change anything yet.

## Step 2 — Decide with the owner

Ask the owner (AskUserQuestion) for every move, merge or removal. Recommend one option first. Record the decision.
The owner may also say "do what you recommend": then take the recommendation and state it in the final message.

## Step 3 — Topic-specific intro text (you write it, en + fr)

The bottom-of-page text falls back to the generic `syllabus.md` / `activities.md` unless a topic file exists:
- `intro/{en,fr}/syllabus.<topic>.md` (lowercase topic, e.g. `syllabus.pv.md`)
- `intro/{en,fr}/activities.<topic>.md`

Rules:
- Each file at least 300 words (`MIN_AD_CONTENT_WORDS`). Check with `wc -w`.
- Same structure as `syllabus.ns.md`: what the topic is, how the skills are ordered, what to look for at home, passed and not yet, short sessions.
- Describe only skills that exist after the decisions in Step 2.
- Write each file with the Write tool. Heredocs in the bash tool break on the apostrophes of French text.
- Then run `npx vitest run src/content src/ads` in `app/apps/web`. It must pass.

## Step 4 — Activity design (activity-designer, sonnet)

One call per skill, run in parallel. Brief: the skill id, its description, its reference row, existing slugs for the skill (from `docs/activity-sweep/tracker.md` and `activities` in `syllabus.generated.json`). Ask for 2–3 activities, each with: slug, concept, question format, difficulty progression, wrong-answer feedback wording, why it is playful for the age.

Tell the designer to read the existing package for any slug marked built before judging it, and to say which ones are REDESIGN.

## Step 5 — Spec

Create `specs/specs/feature/<NNN>-<topic>-<level>-activities/spec.md`. NNN is the next free number (`create-new-feature.sh` computes it; do not guess). The spec holds:
- Background and the decisions from Step 2 (with the reason).
- Done in this feature (intro text).
- One section per skill with its activities (from Step 4) and the title proposal.
- Tasks: syllabus data change, title apply, activity implement or redesign, blog write-up.
- Decisions taken, and any open owner question.

## Step 6 — Syllabus data (only when Step 2 changed the levels)

1. Edit `specs/docs/syllabus-detailed/<LEVEL>.md` and the matching `fr/<LEVEL>.json` together. A partial edit makes `syllabus:check` fail.
2. In `subjects/mathematics`: `npm run syllabus:extract`, then `npm run syllabus:ids`, then `npm run syllabus:check`. The check must print `OK`.
3. If the check fails, revert your edits with `git checkout -- <files>` and report the failure. Do not patch around it.
4. Check `git status` in `subjects/mathematics` shows only the intended files.

If the owner only wants the spec for now, skip this step and leave it as a spec task.

## Step 7 — Close

- The feature is not done until the blog write-up exists (`blog/` sibling repo, specs → app → blog rule). Say so in the final message if it is not written.
- Final message: the decisions taken, files written, and open questions. Keep it short.

## Lessons from the first run (maternelle PV)

- Syllabus sources are three copies (markdown, French JSON, generated). Read the extractor first to see which one it reads.
- An agent's grade-fit verdict is judgment, not curriculum text. Put it to the owner before moving skills.
- Merge a skill into an existing one when it describes the same idea (e.g. teens vs 2-digit build), rather than keeping a near-duplicate.
- Keep a topic's skills that stay in the level; move the others and re-map their existing activities with a regrade.
