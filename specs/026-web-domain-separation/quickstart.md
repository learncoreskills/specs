# Quickstart: Validating Web App Domain/GUI Separation

This is a pure refactor (FR-004/FR-008) — there is no new feature to demo. "Validation" means
proving the automated suite and manual behavior are unchanged, and that the structural guarantees
(FR-001–FR-012) actually hold post-refactor.

## Prerequisites

- Node 24, repo dependencies installed (`npm install` at the `app` repo root — npm workspaces).
- Working on branch `026-web-domain-separation` in the `app` repo (this plan's artifacts live in
  the `specs` repo; the implementation lands in the sibling `app` repo per the project's three-repo
  workflow).

## 1. Automated test parity (SC-002, FR-006)

```bash
# From the app repo root
npm run test --workspaces --if-present
npm run coverage --workspaces --if-present
npm run typecheck --workspaces --if-present
npm run lint
```

**Expected outcome**: full suite passes with no assertion changes attributable to this feature;
coverage stays ≥ 70% lines/branches/functions/statements (the project's enforced threshold).
Every test file that moved (see plan.md Project Structure) must still exist and pass from its new
location — a moved-but-forgotten test (still referencing the old path) would fail typecheck/import
resolution here.

## 2. Domain layer completeness (SC-001)

```bash
# From apps/web/
ls src/mixedSession.ts src/exercises.ts src/registry.ts src/curriculum.ts src/syllabus.ts \
   src/subjectSyllabus.ts src/skillsFramework.ts src/skillsFrameworkSkills.ts 2>&1
# Expected: "No such file or directory" for every one of the above — they now live under src/domain/
```

Confirm no orchestration logic remains inline in `PracticeSession.tsx`: open
[apps/web/src/components/PracticeSession.tsx](../../../app/apps/web/src/components/PracticeSession.tsx)
(post-refactor) and check it contains no `setInterval`, no `appendMasterySignal` call, and no
`validateAnswer` call — only a `usePracticeSession(...)` call and JSX.

## 3. Storage boundary (SC-004)

```bash
grep -rl "storage/masterySignals" apps/web/src/components/
# Expected: no output (empty) — every hit before the refactor is now only under
# apps/web/src/domain/ and apps/web/src/hooks/
```

## 4. Plugin presentation capability (SC-005), per `contracts/plugin-presentation.contract.md`

```bash
# Every exercise package implements toPresentation
grep -rL "toPresentation" packages/exercises/*/src/plugin.ts
# Expected: no output — every package's plugin.ts defines it

# No per-exercise branch remains in the web app's normalization step
grep -n "kind: \"equation\"\|kind: \"choice\"" apps/web/src/domain/session/exerciseRegistry.ts
# Expected: no output (those literals only exist inside plugin packages now)
```

Run each exercise package's own test suite (includes the new equivalence test per
research.md #4):

```bash
npm run test --workspace=packages/exercises/mental-addition
# ...repeat per package, or rely on the root `npm run test --workspaces` from step 1
```

## 5. Component boundary audit (SC-006)

```bash
# Manual/documented audit per FR-012 — expect exactly one file listed: MathematicsRadar.tsx
grep -rl "subjectKey\|exerciseKey" apps/web/src/components/ --include=*.tsx | grep -v test
```

Cross-check the result against the audit recorded in `tasks.md`/PR description at implementation
time: every match other than `components/parent/MathematicsRadar.tsx` must be a component that
receives that value as a prop, not one that branches on it internally.

## 6. Manual run-through (SC-003)

1. Start the app: `npm run dev --workspace=apps/web`.
2. Pick a mixed practice session covering at least two operations (e.g. addition + a baseline
   exercise) across at least two grades.
3. Complete 10 questions: submit one correct answer, one wrong answer, and let one question time
   out (wait 30s without answering).
4. Confirm: identical timer countdown behavior, identical "Correct!" / "Not quite" / "Time's up!"
   feedback text and timing, and identical mastery signal recorded (check via the parent area's
   advancement report) compared to pre-refactor behavior.
5. Open the syllabus view for at least two subjects and confirm displayed topics/grades/mastery
   tags are unchanged (User Story 3's Independent Test).

## Out of scope for this quickstart

No new UI, endpoint, or CLI is introduced — there is nothing new to "run" beyond the existing app.
This quickstart is a before/after equivalence check, not a feature demo.
