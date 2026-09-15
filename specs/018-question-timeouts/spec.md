# Feature Specification: Question Timeouts

**Feature Branch**: `018-question-timeouts`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "For each question and grade there is a max time. If the user didn't reply correctly in this time, timeout and question considered wrong. For the moment we can set all to 30sec. A gauge diminishing to 0, with left time in sec."

## Clarifications

### Session 2026-09-15

- Q: Should the timeout apply to all exercise types and grades? → A: Yes, all exercises, all grades. For now, all use a default 30-second timeout; the system should be architecture-capable of per-exercise and per-grade configuration later.
- Q: What should happen visually when time runs out? → A: A gauge showing time remaining (diminishing toward 0), displayed in seconds. When timeout occurs, the question is marked wrong and the next question is shown.
- Q: Should timeout be silent or should there be feedback that a timeout occurred? → A: The question result should track that a timeout occurred so it can be analyzed (mastery calculations, analytics, etc.), but the UX itself can be silent (the gauge reaching 0, question marked wrong, move to next).
- Q: Can a user still submit an answer after time expires? → A: No. Once the timeout is reached, the input becomes disabled and the answer is automatically marked wrong, forcing progression to the next question.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Timeout occurs and question is marked wrong (Priority: P1)

A child is working through an exercise question. A visual gauge showing seconds remaining (30, 29, 28..., 1, 0) is displayed alongside the question. If the child does not submit a correct answer before the gauge reaches 0, the question is automatically marked wrong, the answer input is disabled, and the exercise progresses to the next question or session end.

**Why this priority**: This is the core behavior — without it, the timeout system does not exist. It affects every child's practice loop.

**Independent Test**: Can be fully tested by starting an exercise, waiting for the 30-second countdown to complete without submitting, and confirming the question is marked wrong and a new question is shown (or session ends).

**Acceptance Scenarios**:

1. **Given** a child is presented with a question and the countdown timer is at 30 seconds, **When** 30 seconds elapse without the child submitting a correct answer, **Then** the question is marked wrong, the input becomes disabled, and the system moves to the next question (or ends the session if no questions remain).
2. **Given** the countdown timer is running and at 5 seconds remaining, **When** the child submits a correct answer, **Then** the question is marked correct, input is accepted, and the system progresses normally (the timeout is disarmed for that question).
3. **Given** the countdown timer reaches 0, **When** the child tries to type or submit an answer, **Then** the input is ignored and the next question is shown automatically.

---

### User Story 2 - Visual countdown gauge is clear and visible (Priority: P1)

The remaining time is displayed as a visual gauge that diminishes as seconds tick down, with the numeric seconds value displayed beside it (e.g., "12 seconds"). The gauge is positioned prominently and updates smoothly in real time, so a child always knows how much time remains.

**Why this priority**: If the timeout system is invisible or confusing, children will be frustrated by questions suddenly being marked wrong without understanding why. Clear visual feedback is essential to a fair experience.

**Independent Test**: Can be fully tested by starting an exercise and observing the countdown gauge over time, confirming it is visible, readable, updates every second, and reaches 0.

**Acceptance Scenarios**:

1. **Given** a new question is presented, **When** the question is first shown, **Then** the countdown gauge is visible showing 30 seconds and begins counting down immediately.
2. **Given** the countdown is active, **When** 1 second passes, **Then** the gauge and numeric display both update to show the new value (e.g., 29 seconds).
3. **Given** the countdown is at 1 second, **When** 1 more second passes, **Then** the gauge reaches 0, the input is disabled, and the question is marked wrong.

---

### User Story 3 - Timeout result is captured for analytics and mastery tracking (Priority: P2)

Each question result includes metadata recording whether the question ended due to a timeout, a wrong answer, or a correct answer. This data is stored in the child's progress history so educators/parents can analyze time-management patterns and the mastery engine can incorporate timeout behavior into competency tracking.

**Why this priority**: Without capturing timeout events as distinct from regular wrong answers, there is no way to tell if a child timed out due to lack of speed or deliberate abandonment. This matters for accurate mastery assessment and progress analysis. Depends on User Story 1 (timeout behavior must exist first).

**Independent Test**: Can be fully tested by completing an exercise with at least one timeout, then reading the stored result/session data and confirming a timeout flag or result type is present and correctly attributed to the timed-out question.

**Acceptance Scenarios**:

1. **Given** a child's answer times out on a question, **When** the result is stored, **Then** the result record indicates the reason is "timeout", not just "wrong".
2. **Given** a parent or educator views a child's progress history for a session, **When** they see an incorrectly answered question, **Then** they can distinguish whether the child submitted a wrong answer or the question timed out (via the session/result data or a UI label).

---

## Edge Cases

- What happens if the network/browser is slow and a correct answer arrives just after the timeout moment? → Treat it as a late arrival; do not count it. The timeout is the canonical signal; the input is disabled at that point.
- What happens if a child closes the app or the session pauses/resumes? → Timeout is per-question per-session. If a session is paused/resumed, a new question gets a fresh 30-second countdown; prior questions' timeouts are resolved and stored.
- What if a child submits their answer at exactly the same moment the timeout fires? → Race condition should favor the submission if it arrives before the timeout is processed server-side (determinism required by Principle VI, so ties are resolved consistently). For now, treat client-side timeout as canonical since there is no server in V1.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST display a countdown timer (visual gauge + numeric seconds) showing time remaining, starting from 30 seconds for every question, updating every 1 second.
- **FR-002**: System MUST automatically mark a question as wrong if 30 seconds elapse without a correct answer being submitted.
- **FR-003**: System MUST disable the answer input once the timeout is reached, preventing further submissions for that question.
- **FR-004**: System MUST move to the next question or end the session when a timeout occurs, without requiring manual intervention.
- **FR-005**: System MUST record in the question result whether the outcome is "timeout", "correct", or "wrong-answer", not conflating timeout with regular wrong answers.
- **FR-006**: Timeout duration MUST be configurable per-exercise and per-grade (architecture support), with a default fallback of 30 seconds for all combinations.
- **FR-007**: System MUST NOT allow a child to submit an answer once the timeout has been reached.

### Key Entities

- **Question Result**: Enhanced to include `endReason: 'correct' | 'wrong-answer' | 'timeout'` (currently untyped or treated as boolean correct/incorrect).
- **Exercise Session**: Tracks which questions timed out; this is available for mastery calculation and parent/educator review.
- **Timeout Config**: A configuration object per exercise/grade combination: `{ exerciseId: string, grade: Grade, timeoutSeconds: number }`, with a default entry for unmapped (exercise, grade) pairs.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child can complete an exercise and see the countdown timer on every question; timer is visible and legible in phone (400px) through desktop (1920px) widths.
- **SC-002**: Timeout occurs correctly: a child who makes no submission within 30 seconds is automatically moved to the next question, with the prior question marked wrong.
- **SC-003**: Result data captured: At least 80% of question results in a sample session include a distinct `endReason` field indicating timeout, correct, or wrong-answer (test by reading stored session data).
- **SC-004**: No regressions: Existing exercise flows (correct answer, wrong answer, multi-attempt patterns if supported) continue to work without interference from the new timeout layer.

## Assumptions

- The child's device clock is synchronized to within ±5 seconds of real time (countdown precision is not sub-second).
- All exercises (mental-addition, direct-comparison, subtraction, multiplication, division, etc.) will use the same timeout system — there is no exercise-specific timeout logic needed for v1.
- For v1, all question timeouts are 30 seconds regardless of grade; per-grade/per-exercise configuration can be added later without breaking the core countdown/result-capture logic.
- The mastery engine's current logic (e.g., how many correct answers in a row → mastery increase) does not change; timeout is only a new way a question can be marked wrong, not a new competency state.
- The countdown starts immediately when a question is rendered (no pre-countdown "get ready" delay).
- If a session is paused and resumed, the countdown for the *current* question starts fresh; prior questions' results (including timeouts) are already final.
