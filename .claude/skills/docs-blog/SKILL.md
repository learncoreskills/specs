---
name: "docs-blog"
description: "Given a completed feature's spec, write/update today's blog post and, if relevant, specs/docs/ — the manual doc step called once implementation is done."
argument-hint: "Feature slug/number (or spec.md path)"
user-invocable: true
disable-model-invocation: false
---

## Purpose

The mandatory completion step from `blog/CLAUDE.md` and [[blog_writeup_completion_check]], as an
explicit skill instead of something to remember to do inline. Call this once a feature's
implementation is finished (all task groups done, merged to main).

## Steps

1. Read the feature's `spec.md` (path/slug from `$ARGUMENTS`, or infer from current branch).
2. **Blog (required)**: follow `blog/CLAUDE.md` exactly — one narrative post per day, general
   audience, no implementation detail. Check whether `blog/YYYY-MM-DD-<slug>.md` for today already
   exists:
   - exists → add a substantial paragraph/section about this feature to it
   - doesn't exist → create it, following the current-format examples named in `blog/CLAUDE.md`
3. **specs/docs/ (only if relevant)**: if this feature changes architecture or product-facing
   behavior described in `specs/docs/architecture/` or `specs/docs/product/`, update the relevant
   file(s) there. Skip silently if nothing there is affected — don't force an edit.
4. Report which files were written/updated. Do not touch app code, tests, or tasks.md from this
   skill.

## Notes

- This skill does not check implementation status — run it after confirming the feature is
  actually done (all task groups complete, validated, merged).
- Keep the blog paragraph in the target repo's voice: story-style, concrete, no file/function/spec
  names — see [[blog_writeup_completion_check]] for the tone reference posts.
