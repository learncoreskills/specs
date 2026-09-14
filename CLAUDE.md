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
`../blog/` have a `YYYY-MM-DD-<slug>-plan-and-implementation.md` entry for this feature? If not,
write one — match the existing posts' format (title `# Nth feature: <name> — plan +
implementation`; sections `## planning`, `## implementation`, `## verification`; closing
"where things stand" / "next up" paragraph). See any file in `../blog/` for a concrete example.
