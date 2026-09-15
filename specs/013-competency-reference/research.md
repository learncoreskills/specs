# Phase 0 Research: Parent Competency Reference

No `[NEEDS CLARIFICATION]` markers remain in `spec.md` — the one scope question with real product
impact (whether non-mathematics subjects could show real skill text, not just bare domain names)
was resolved with the user before the spec was written, and required amending the constitution to
v1.6.0. This file records the remaining small implementation-shaping decisions.

## Decision: Reuse `skillsFrameworkDomains` as the subject list, add a sibling data file for skills

**Decision**: Add a new `apps/web/src/skillsFrameworkSkills.ts` module with grade-tagged skill text
per domain, keyed by the same `domainKey` values already defined in `apps/web/src/skillsFramework.ts`
(`skillsFrameworkDomains`, added in 012-progression-radar-chart for the whole-child radar). Do not
introduce a second domain list or renumber/rename domains.

**Rationale**: `skillsFrameworkDomains` already encodes the framework's 20 domains, in the
document's order, with stable keys. Reusing it means subject identity and order are defined in
exactly one place; the new file only adds the grade-by-grade detail the radar chart doesn't need.
Keying by the same `domainKey` string (rather than, say, re-deriving keys from labels) keeps the
two files trivially joinable in the component.

**Alternatives considered**:
- *A single merged file combining domain metadata and skill text*: rejected — would require
  touching/re-reviewing the existing, already-shipped `skillsFramework.ts` (and its radar-chart
  consumer) for a feature that only needs to add data beside it, not change it.
- *Deriving skill text from `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` at build time (a markdown
  parser/codegen step)*: rejected for this feature — the project has no existing build-time content
  pipeline, and the framework document is explicitly a "long-horizon reference" the team edits by
  hand and rarely; a hand-maintained static snapshot (documented as such in the file's own comment)
  is simpler and matches how `skillsFrameworkDomains` itself is already maintained (by hand, with a
  comment pointing back at the source document for anyone updating it).

## Decision: Progressive disclosure via per-subject expand/collapse, no search/filter

**Decision**: Each subject renders collapsed (name only) by default; expanding one subject reveals
its grade tiers and their skills. No search box, filter, or "expand all" control in this iteration.

**Rationale**: Directly satisfies SC-002/SC-003 (collapsed view is scannable; a parent can reach one
subject/grade without wading through the rest) with the simplest possible interaction — a parent
opens what they care about and nothing else demands attention. `spec.md`'s Assumptions section
already flags search/filter as a possible later enhancement, not required for this feature.

**Alternatives considered**:
- *Tabs per subject*: rejected — 20 tabs does not fit cleanly on a phone-width screen and would
  need its own overflow/scrolling treatment, adding complexity progressive disclosure avoids.
- *One long always-expanded page with anchor links*: rejected — directly conflicts with "make sure
  the screen is not too messy" and SC-002 (collapsed view must not itself be a wall of text).

## Decision: Native disclosure semantics (`<details>`/`<summary>`), not a custom accordion widget

**Decision**: Implement subject (and, within a subject, grade-tier) expand/collapse using native
HTML disclosure elements, styled to match `docs.css`, rather than hand-rolling open/close state and
ARIA attributes.

**Rationale**: Native `<details>`/`<summary>` gives keyboard operability, screen-reader semantics,
and independent open/close state for free, with no state-management code — appropriate for content
that is purely static and has no interaction beyond "show/hide this section." Matches the project's
general preference (seen elsewhere in `apps/web`) for reaching for the simplest mechanism that
satisfies the requirement rather than adding a UI-library dependency for one widget.

**Alternatives considered**:
- *A controlled React accordion component with its own open-subject state*: rejected as
  unnecessary complexity — nothing in the spec requires single-open-at-a-time behavior (Edge Cases
  in spec.md explicitly allow multiple subjects open at once), and native elements already give
  each section independent state.
