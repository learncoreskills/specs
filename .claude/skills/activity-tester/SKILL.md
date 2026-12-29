---
name: "activity-tester"
description: "Launch the mathematics activity playground (dev-only Vite preview) so each activity can be opened, checked, approved and commented on for adjustments. Use when the user asks to open, launch or run the activity tester or playground."
user-invocable: true
disable-model-invocation: true
---

## Purpose
Start the local playground that previews every discovered activity standalone and stores per-activity
feedback (checked, approved, comment). The user reviews activities there and writes comments; Claude
reads them later when asked to make adjustments.

## Steps
1. Start the server in the background from the subject folder:
   `cd C:\Dev\learnCoreSkills\subjects\mathematics` then `npm run preview`
   (Vite config: `playground/vite.config.ts`). Run it with `run_in_background`; do not poll.
2. Read the first few lines of its output for the `Local:` URL. Vite moves to the next free port
   when 5173 is taken (5174 was used on 2026-10-24), so report the URL it actually printed.
3. Tell the user the URL and stop. Feedback is written by the playground itself, not by Claude.

## Notes
- Dev-only. Not part of the subject build (`npm run build`).
- If the server is already running, Vite reports another port; that is fine, just give the URL.
