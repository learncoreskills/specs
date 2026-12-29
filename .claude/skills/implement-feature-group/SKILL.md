---
name: "implement-feature-group"
description: "Implement exactly one standalone task group (phase/user story) from an existing feature's tasks.md, then stop and hand off to a new chat for the next group."
argument-hint: "Feature slug/number, and optionally which group (defaults to the next incomplete one)"
user-invocable: true
disable-model-invocation: false
---

## Purpose

Project convention: implementation runs in a fresh chat per standalone task group, not one long
chat for the whole feature. This keeps each chat's context scoped to one group instead of
accumulating the whole feature's history. This skill picks one group and stops — it does not
loop over the rest of the feature.

## Steps

1. Locate the feature's `tasks.md` (use the slug/number given, or infer from the current branch
   name if not given).
2. Identify task groups by their `## Phase N: ...` headings (Setup and Foundational phases count
   as part of whichever group needs them first if not already done). Determine the **next
   incomplete group**: the first phase/user-story block containing any task not marked `[X]`,
   unless the user named a specific group in `$ARGUMENTS`.
3. Confirm the target group with the user in one line before starting (name + task count), unless
   they already named it explicitly in `$ARGUMENTS`.
4. Run `speckit-implement`, scoping it to only that group's tasks via `$ARGUMENTS` (pass the
   phase/user-story name and its task IDs explicitly so it doesn't drift into other groups).
5. When that group's tasks are all `[X]`, run validation (`scripts/validate.ps1 -Repo app`) before
   considering the group done — per [[testing_before_commit]] and [[validate_via_skill_not_manually]].
6. Stop. Do not proceed to the next group automatically. Report:
   - which group was completed
   - validation result
   - whether more groups remain in tasks.md
   - if yes: tell the user to start a **new chat** and run this skill again for the next group
   - if this was the last group: remind the user of the remaining steps — merge to main
     ([[merge_app_branch_to_main]]) and the blog write-up ([[blog_writeup_completion_check]]), via
     the `docs-blog` skill.

## Notes

- Never launch a dev server or drive the app via browser/GUI automation here — see
  [[no_gui_testing_in_implement]].
- If tasks.md has no groups left incomplete, say so and don't invoke `speckit-implement` at all.
