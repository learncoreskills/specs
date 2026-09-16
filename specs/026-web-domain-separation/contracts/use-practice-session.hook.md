# Hook Contract: `usePracticeSession`

**Location**: `apps/web/src/hooks/usePracticeSession.ts`

**Consumers**: `apps/web/src/components/PracticeSession.tsx` (sole consumer at feature completion,
per FR-002).

## Purpose

The single entry point `PracticeSession.tsx` uses to obtain everything it needs to render a
practice session — current question, feedback state, countdown, and the action to submit an
answer — without containing any timer, validation, mastery-signal, or advance/completion logic
itself (FR-002).

## Signature

```ts
function usePracticeSession(props: {
  childId: string;
  selections: PracticeSessionSelection[];
  onComplete: () => void;
  feedbackDelayMs?: number; // default 1200, overridable for tests (parity with today's prop)
}): UsePracticeSessionResult;
```

## Return shape

```ts
interface UsePracticeSessionResult {
  /** Current question, or undefined once the session/component should render nothing (parity with
   *  today's `if (!question) return null` early-return in PracticeSession.tsx). */
  question: NormalizedQuestion | undefined;
  /** The exercise this question belongs to (for the "Addition · Grade 2"-style header). */
  exerciseLabel: string;
  /** 0-based index of `question` within the session. */
  currentIndex: number;
  /** Total questions in the session (today: the fixed SESSION_LENGTH = 10). */
  sessionLength: number;
  /** Seconds left on the current question's countdown (0-30 today). */
  secondsRemaining: number;
  /** Non-null while feedback is being shown after a submission or timeout. */
  feedback: { correct: boolean; reason: "submission" | "timeout" } | null;
  /** Display text for the correct answer once feedback is shown (option label for "choice",
   *  raw value for "equation" — never a bare option id). */
  correctAnswerDisplay: string;
  /** Call with the typed number (equation) or chosen option id (choice). No-op if feedback is
   *  already showing or there is no current question (parity with today's guard). */
  submitAnswer: (rawAnswer: number | string) => void;
}
```

## Behavioral rules (parity with today's `PracticeSession.tsx`, FR-004)

1. On mount, composes exactly one session via `composeMixedSession(selections, Date.now())`,
   memoized for the hook's lifetime (parity with today's `useState(() => composeMixedSession(...))`
   — the session is not recomputed on re-render).
2. A per-question countdown starts at 30s and ticks down every 100ms of wall-clock elapsed time
   (parity with today's `setInterval` implementation), independent of React re-render timing.
3. If no answer is submitted before the countdown reaches 0, the hook automatically treats this as
   a timeout: records a `"timeout"` mastery signal via the domain layer (never directly touching
   `storage/*` from the hook — FR-003), sets `feedback = { correct: false, reason: "timeout" }`,
   waits `feedbackDelayMs`, then clears feedback and advances/completes.
4. `submitAnswer(rawAnswer)` validates via the question's originating plugin, records a `"correct"`
   or `"wrong-answer"` mastery signal via the domain layer, sets `feedback = { correct, reason:
   "submission" }`, waits `feedbackDelayMs`, then clears feedback and advances/completes.
5. Advancing means `currentIndex + 1`, a fresh 30s countdown, and a fresh `questionStartedAt`. If
   `currentIndex + 1 >= sessionLength`, `onComplete()` fires instead of advancing (parity with
   today's `SESSION_LENGTH` check).
6. A mixed session's mastery signal is always attributed to the question's own originating
   exercise (matched by the question id's `${pluginId}-` prefix), never assumed to be the first
   selection — parity with today's `selections.find(...)` logic in `PracticeSession.tsx:44-46`.

## Non-goals / boundaries

- The hook itself MUST NOT import from `apps/web/src/storage/*` directly; it calls into
  `domain/session/*`, which is the only layer allowed to call `storage/masterySignals.ts`
  (FR-003).
- The hook MUST NOT introduce any new feedback state, timing value, or wording beyond what
  `PracticeSession.tsx` produces today (FR-004/FR-008).

## Test parity requirement

Every existing assertion in `apps/web/src/components/PracticeSession.test.tsx` MUST continue to
pass unmodified in behavior against a `PracticeSession.tsx` that only calls this hook (spec User
Story 1's Independent Test). New tests for this hook's internal decision/timer behavior belong in
`apps/web/src/domain/session/practiceSession.test.ts` (pure logic) and
`apps/web/src/hooks/usePracticeSession.test.tsx` (React wiring), per research.md #2.
