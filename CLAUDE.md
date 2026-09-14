# CLAUDE.md

## Feature completion checklist — do not skip the blog step

The project constitution (`.specify/memory/constitution.md`, "Development Workflow") mandates a
strict three-repo sequence for **every** feature, in order:

1. **`specs`** — spec.md written and constitution-consistent, before implementation begins.
2. **`app`** — the actual implementation, matching the approved spec.
3. **`blog`** — a write-up of what was implemented, in the sibling `blog` repo.

**A feature is NOT complete until all three exist.** None of the `/speckit-*` skills
(clarify/plan/tasks/analyze/implement) check for the blog write-up — it's easy to finish
implementation, verify it, and report "done" while forgetting this step entirely (this has
happened before on this project).

**Before telling the user a feature or implementation is finished**, explicitly check: does
today's `../blog/YYYY-MM-DD-<slug>.md` post (as of 2026-09-14, one compact narrative post per
*day*, not per feature — see `../blog/CLAUDE.md`) mention this feature? If today's post doesn't
exist yet, write it; if it does, add a short paragraph to it rather than creating a new file. Keep
it story-style for a general audience — no section headings, no implementation detail. See any
2026-09-12/13/14 file in `../blog/` for a concrete example of tone and length.
