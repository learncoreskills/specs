# Quickstart: Validating the Mathematics Syllabus View & Competency Grade Score

Prerequisites: `app` repo checked out, dependencies installed (`npm install` at repo root),
Node/npm versions per `app/package.json` engines. All commands run from `app/`.

## 1. Unit-level validation (mastery-engine scoring rule)

```bash
npm run test --workspace=@learncoreskills/mastery-engine
npm run coverage --workspace=@learncoreskills/mastery-engine
```

Expected: `grade-mastery.test.ts` and new `competency-score.test.ts` pass; coverage stays at the
package's existing 95% threshold. Confirms, per data-model.md and contracts/mastery-engine.md:
- < 20 attempts → not-evaluable/Not yet (SC-003).
- ≥ 20 attempts, most-recent-20 ≥ 80% → Passed (fast pass).
- ≥ 20 attempts, most-recent-20 < 80%, last-50 average ≥ 80% → Passed (rolling fallback, spec
  Edge Cases 15/20-but-50-average example).
- Previously-passing signal log, then enough low-scoring attempts appended to drag the last-50
  average below 80% → reverts to Not yet (SC-004).
- A competency with empty/no `scoreInputs` → not-evaluable, never throws (Edge Cases).

## 2. Weighting/formula validation

```bash
npm run test --workspace=@learncoreskills/mastery-engine -- competency-score
```

Manually construct (in the test file, per existing `makeSignals` helper convention) a
competency with:
- Two activity inputs, equal weight (default) — confirm score is their simple average.
- One activity + one prerequisite competency input, explicit unequal weights — confirm weighted
  average matches `Σ(score×weight)/Σ(weight)`.
- A prerequisite chain two levels deep — confirm recursive resolution terminates and matches
  hand-computed expected value.

## 3. Whole-repo regression check (existing consumers pick up the new rule)

```bash
npm run typecheck --workspaces --if-present
npm run test --workspaces --if-present
npm run coverage --workspaces --if-present
```

Expected: `daily-session.ts`, `useMastery.ts`, `mathematicsRadar.ts`, `TopicMasteryTags.tsx`,
`GradePicker.tsx`, `skillTable.ts` tests still pass without call-site changes — confirms FR-005
(single replaced gate, no parallel system) held in practice, not just by code inspection.

Alternatively, run the project's existing single validation entry point if preferred:
```bash
app/scripts/validate.sh
```
(lint + typecheck + test + coverage in one script, per the project's validate-before-commit
convention.)

## 4. Manual/UI validation (dev server)

```bash
npm run dev --workspace=apps/web
```

1. Open a child profile with `schoolGrade` set (e.g. Grade 2) and some existing practice history
   in at least one Mathematics competency.
2. Navigate to the Mathematics subject page (`/subjects/mathematics`).
3. Open the syllabus view. **Expected**: every Grade 2 competency listed exactly once, each
   labeled Passed or Not yet (AS-1, SC-001).
4. Click "next grade" then "previous grade" twice. **Expected**: list/statuses update per grade
   shown; returns to original Grade 2 content unchanged (AS User Story 2, SC-002).
5. At the lowest defined grade, confirm "previous grade" is disabled/absent; at the highest,
   confirm "next grade" is disabled/absent (AS-2/AS-3 of User Story 2).
6. Click a "Not yet" competency at a *browsed* (non-current) grade. **Expected**: existing
   practice/session flow opens scoped to that competency at that browsed grade — not the child's
   own school grade (FR-008/FR-009). Confirm the child's stored `schoolGrade` is unchanged after
   returning (FR-009's read-only guarantee).
7. Complete a session reached this way, return to the syllabus view. **Expected**: status
   reflects the new attempts immediately (User Story 3, AS-2).
8. Repeat step 1 with a profile whose `schoolGrade` is `null`. **Expected**: syllabus opens to
   the lowest available grade (Edge Cases, FR-003).
9. If any grade currently has zero competencies defined, browse to it. **Expected**: a clearly
   labeled empty state, not an error; adjacent-grade navigation still works (Edge Cases).

## 5. Constitution/documentation checks (non-code)

- Confirm `research.md`/code comments still label the 80%/20/50 rule and equal-weight default as
  provisional (Principle II, FR-012) — this is a documentation check, not a test assertion.
- Per this repo's `CLAUDE.md`: after implementation lands in `app` and is verified here, confirm
  today's `blog` post mentions this feature before considering it complete — outside the scope of
  this quickstart's technical checks but required for the three-repo workflow.
