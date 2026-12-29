---
name: "activity-batch"
description: "Implement the next batch of about 20 open activity tasks from a spec via one Sonnet subagent, then validate and ship (commit + push main) with PowerShell scripts. Use for the spec 066/067/068 activity backlog."
user-invocable: true
disable-model-invocation: true
---

## Purpose
Keep the orchestrator cheap: scripts do validation, commit and push; one Sonnet subagent per
batch does the judgment work (writing activities). Main session only relays results.

## Steps
1. Pick the batch: the next open task range in the feature's `tasks.md` covering about 20 activities.
   Note the feature folder and task IDs (e.g. `specs/067-pv-g4-activities`, T001-T009).
2. Spawn ONE `speckit-phase-implementer` (mode `phase`, model `sonnet`) with: the feature folder,
   the exact task IDs, the target repo (`C:\Dev\learnCoreSkills\subjects\mathematics`), "do not
   commit", "skip blog tasks", and a reply limit of 150 words. Do not paste files or history.
3. When it reports, run validation with a script, not reasoning:
   `powershell -File C:\Dev\learnCoreSkills\specs\scripts\validate.ps1 -Repo mathematics -Quick`
   Read only the last line. On `FAIL: ...`, spawn a Sonnet fix agent with that line plus the log path.
4. Ship with a script:
   `powershell -File C:\Dev\learnCoreSkills\specs\scripts\ship.ps1 -Message "feat(<spec>): <tasks>" -Repo mathematics`
   Last line is `SHIPPED: ...` or `FAIL: ...`. Tick the done tasks in `tasks.md` (the implementer does this).
5. Repeat with the next batch until no open tasks remain in the activity specs (066, 067, 068).

## Shell prerequisite
PowerShell here does not have git on PATH. Before running `ship.ps1`, run:
`$env:Path = "C:\Program Files\Git\cmd;" + $env:Path`
(`ship.ps1` now stops with `FAIL: git not on PATH` instead of reporting a false "clean".)

## Rules
- Batches run sequentially: they edit the same repo.
- Commit and push only at batch boundaries (the user asked for a push every ~20 activities).
- Blog tasks (T0xx "blog write-up") are left for `docs-blog` after the feature is done.
