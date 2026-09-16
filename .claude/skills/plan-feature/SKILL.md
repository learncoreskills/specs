---
name: "plan-feature"
description: "Run the full spec->clarify->plan->tasks sequence for one feature in a single pass, so analysis happens in one chat before implementation starts elsewhere."
argument-hint: "Feature description (for a new feature) or existing feature slug/number to continue"
user-invocable: true
disable-model-invocation: false
---

## Purpose

Project convention: analysis (spec, clarify, plan, tasks) happens together in one chat;
implementation happens later in a separate, fresh chat per task group (see the
`implement-feature-group` skill). This skill is the orchestrator for the analysis half — it does
not reimplement `/speckit-*` logic, it calls those skills in order.

## Steps

1. Call `speckit-specify` with the user's feature description (or, if continuing an existing
   feature slug/number, skip to the matching step below based on what already exists).
2. Call `speckit-clarify` on the resulting spec. If it reports nothing to clarify, continue; if it
   asks questions, relay them to the user and wait for answers before continuing.
3. Call `speckit-plan`.
4. Call `speckit-tasks`.
5. Stop here. Do **not** call `speckit-implement` or write any application code in this chat —
   report that spec/plan/tasks are ready and tell the user to start a new chat to implement (per
   [[merge_app_branch_to_main]]-style handoff, implementation happens elsewhere).

## Notes

- If any step fails or the constitution check in `speckit-plan` fails, stop and surface the
  failure rather than pushing ahead to the next step.
- Skip a step only if its artifact already exists and is up to date with the previous artifact
  (e.g. don't regenerate tasks.md if plan.md hasn't changed since it was last generated) — check
  before assuming, don't ask the user to confirm what you can verify from file timestamps/content.
- Keep the summary at the end short: what was created/updated, and the one next action (start a
  new chat, run `implement-feature-group`).
