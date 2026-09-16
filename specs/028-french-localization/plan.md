# Implementation Plan: Complete French Localization

**Branch**: `028-french-localization` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/028-french-localization/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

`027-seo-optimization` shipped a minimal `strings.ts`/`useTranslation()` translation table but only
wired it into nav, docs-index, and blog-index chrome (9 keys total). Everywhere else — page
headings, buttons, form labels, status/empty/error messages, confirmation dialogs, and
`aria-label`/alt-text accessibility strings across ~29 components — still renders hardcoded English
regardless of the selected language. This feature extends the *existing* `Record<Language,
Record<StringKey, string>>` table and `useTranslation()` hook (no new mechanism, no new
routing/switcher) to cover every remaining interface chrome string, adds ICU MessageFormat-style
parameterization for strings with dynamic values (counts, names, percentages) so French word order
and pluralization can differ from English, adds a build-time lint rule that fails when a
`StringKey` is referenced whose French value is missing at the *string-key* level (English fallback
stays for legitimate gaps at the *runtime/data* level, e.g. a `sourceId` outside the catalog),
and audits/fixes layout across the converted components so longer French text doesn't truncate or
overflow. `pageMetadata.ts` already derives per-language title/description for every current
`RouteDescriptor` kind (home, subject, docsIndex, doc, blogIndex, blogPost, parent) — the plan/
research phase confirms whether FR-003 has any concrete gap today or is purely a forward guarantee.

## Technical Context

**Language/Version**: TypeScript 5.x, React 18, Node 20 (matches existing `apps/web`)

**Primary Dependencies**: React Router v6 (`:lang` URL segment, unchanged), `@learncoreskills/preferences`
(`Language` type, `localStorage` preference, unchanged), Vitest + Testing Library, ESLint flat
config (`typescript-eslint`)

**Storage**: N/A — translation table is a static in-repo TypeScript module (`src/i18n/strings.ts`),
same as today; no persistence/runtime data model change

**Testing**: Vitest (`npm test` / `npm run coverage` in `apps/web`), React Testing Library for
component-level assertions that French mode renders French text; a new static/lint-level check for
FR-006 (see Research Decision 3)

**Target Platform**: Browser (responsive web app/PWA — phone, tablet, desktop), matches constitution's
platform constraint

**Project Type**: Web application (existing single `apps/web` React SPA + prerendered static output;
no frontend/backend split)

**Performance Goals**: No new performance goal — this is a text/content change to existing rendered
components; must not regress first-paint (FR-007's "no full reload" and the existing SSR/prerender
first-paint guarantee from `027-seo-optimization` both continue to hold)

**Constraints**: No flash of untranslated content on `/fr/...` first paint (spec Acceptance Scenario
2); no layout truncation/overlap from longer French strings (FR-009) across phone/tablet/desktop;
FR-006's missing-translation detection must run pre-merge (CI/lint), not only at runtime

**Scale/Scope**: ~29 non-test `.tsx` components under `apps/web/src`, plus `packages/exercises`
(currently no exercise-plugin UI components exist yet, so no plugin-string work is in scope today);
current `StringKey` union has 9 keys — expected to grow to on the order of 60-120 keys once every
button/label/message/aria-label across all components is enumerated (exact count is a Phase 1
data-model.md output, not guessed here)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **VII. Multilingual and Multi-Subject by Design** — directly satisfied: this feature is the
  concrete payoff of "no user-facing string MUST be hardcoded" — it finishes wiring the
  architecture that principle already mandated. PASS.
- **I. Exercise-First, Not Lesson-First** — no change to the practice loop's structure; only the
  text rendered within it. PASS (not applicable).
- **II. Mastery Over Completion** — no change to mastery computation or its display logic, only the
  language of labels around it. PASS (not applicable).
- **III. Progressive, Non-Linear Difficulty** — no change to tier/grade logic. PASS (not applicable).
- **IV. Local-First Privacy** — translation table is static, bundled, client-side; no new network
  call, no new data collection. PASS.
- **V. Plugin Architecture for Exercises** — no exercise plugin currently has hardcoded UI strings
  (confirmed: `packages/exercises` has no `.tsx` files yet); if/when a plugin adds UI text it MUST
  use the shared `useTranslation()` contract rather than an ad hoc scheme, consistent with "one
  stable, shared contract." No violation; noted for future plugins. PASS.
- **VI. Determinism & Testability** — string lookup is a pure function of `(lang, key, params)`;
  fully unit-testable, no non-determinism introduced. PASS.
- **VIII. Free Core, Paid Convenience** — localization is part of the core interface, not gated.
  PASS (not applicable).
- **Development Workflow (three-repo sequence)** — this plan itself is step 1 (`specs`); `app`
  implementation and a `blog` write-up follow per the mandated sequence. Tracked, not a gate
  violation.
- **Development Workflow (no GUI-driving during implementation)** — validation for this feature is
  unit/component tests (Vitest + Testing Library asserting rendered text per language) plus the new
  lint rule; no dev-server/Playwright validation step is planned, consistent with the constitution.

**Result**: No violations. No entries needed in Complexity Tracking.

**Post-Phase-1 re-check**: Design artifacts (research.md, data-model.md, contracts/, quickstart.md)
introduce no new dependency, no new runtime data model, no new server/backend, and no exercise-plugin
change — every gate above still holds after design. The one new build-time artifact (the ESLint rule)
runs inside the existing `npm run lint` gate already covered by Principle VI (deterministic,
unit-tested via `RuleTester`) and the constitution's existing validation workflow. No new violations;
Complexity Tracking remains empty.

## Project Structure

### Documentation (this feature)

```text
specs/028-french-localization/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
app/                                    # sibling repo — implementation lands here (per constitution)
├── apps/web/src/
│   ├── i18n/
│   │   ├── strings.ts                  # StringKey union + en/fr table — EXTENDED (9 → ~60-120 keys),
│   │   │                                # plus parameterized-string support for dynamic values
│   │   ├── useTranslation.ts           # EXTENDED: t(key, params?) signature for interpolation
│   │   └── useTranslation.test.ts(x)
│   ├── components/                     # ~29 .tsx files — EACH AUDITED: every hardcoded button/
│   │   ├── **/*.tsx                    # label/heading/message/aria-label/alt/placeholder routed
│   │   │                                # through t(...) instead of a literal string
│   │   └── **/*.test.tsx               # EXTENDED: assert French output per component, not just English
│   ├── seo/
│   │   └── pageMetadata.ts             # Verified (Phase 0 research) for FR-003 gap, extended only
│   │                                    # if a real gap is found for a route kind not yet covered
│   └── eslint rule / lint config       # NEW: FR-006 detection (see research.md Decision 3) —
│                                        # exact mechanism (custom ESLint rule vs. a small script
│                                        # run in CI) decided in Phase 0, not guessed here
└── packages/exercises/                 # No .tsx UI components exist today — no changes expected;
                                          # contracts/ records the shared-contract expectation for
                                          # future plugins per Constitution Principle V

blog/                                   # sibling repo — write-up lands here once app work is done
```

**Structure Decision**: Single existing web app (`app/apps/web`), no new project/package. This
feature extends the `src/i18n/` module and touches every component under `src/components/` that
renders user-facing text, following the existing `027-seo-optimization` file layout rather than
introducing a new structure. No `backend/`/`frontend/` split applies (client-only per ADR-0006).

## Complexity Tracking

*No Constitution Check violations — this section is intentionally empty.*
