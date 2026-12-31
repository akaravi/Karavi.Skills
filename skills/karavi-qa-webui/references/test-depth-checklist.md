# Test depth checklist

Internal checklist for making each phase of this skill repeatable and
evidence-based. Use it as a planning aid before and during the run; it never
replaces the phases in `SKILL.md`.

## 1. Explicit oracle per scenario

Before starting a flow, write down in your run notes:

- **Goal:** the single user outcome being verified.
- **Pass oracle:** the concrete observable state that proves success (specific
  heading text, URL, row content, status badge, toast text).
- **Forbidden state:** what must never be visible on success (error banner,
  console error, stale row, disabled primary button).
- **Scope stop:** the last page/step that belongs to this scenario.

"No error" is not an oracle. A scenario without a pass oracle is `not-run`.

## 2. Bounded exploration

- Every section gets a budget: max pages, max actions per page, max wait per
  action. When a budget is exhausted, record `not-run` with the reason and move on.
- Use a short charter per section: target area, risk being probed, and the
  concrete checks (navigation, form negative/positive, table controls, states).
- Useful probing heuristics: boundaries (0, 1, max), empty input, long text,
  special characters, duplicate values, rapid double-submit, back/refresh
  mid-flow, direct URL to a protected page, expired session.
- Run the same check twice when the result looks unstable (intermittent bug);
  record both outcomes.

## 3. Test data design

- Names: `TEST_AI_<section>_<two-digit number>`; keep them unique per run.
- Values must satisfy the form's real validation rules so a failure is not
  caused by bad test input.
- Track every created item in a run list (identifier + section + page path)
  and delete in reverse creation order at the end of the section.
- After cleanup, search `TEST_AI_` again; any hit goes to the leftover-data table.
- Never mutate existing non-`TEST_AI_` records to "make a test easier".

## 4. Accessibility and cross-browser quick checks (Phase 5)

On key pages, in addition to the three viewports:

- Keyboard: `Tab` reaches interactive controls in a sensible order; focus ring
  is visible; modals trap focus and close with `Escape`.
- Forms: every input has a visible label; errors are announced/visible next to
  the field, not only as a toast.
- Images: meaningful images have alt text; icon-only buttons have an accessible
  name (`aria-label` or visible tooltip).
- Contrast and zoom: text remains readable at 200% zoom / `375x812`.
- If the host can run another browser engine through Playwright MCP, repeat one
  smoke page; otherwise record the engine used and mark others `not-run`.

## 5. Report quality (Phase 7)

- One bug = one row with one title naming the broken behavior and the page.
- Reproduction steps are numbered, start from the entry URL, and contain the
  exact data used (`TEST_AI_...`).
- Evidence is attached only from this run: snapshot text, console message,
  network method/path/status, or screenshot description.
- Separate facts from guesses; mark guesses `[INFERENCE]`.
- Do not merge unrelated symptoms into one bug; do not split one root cause
  into several bugs.

## 6. Graduation: from finding to a scripted test (optional, after the report)

When the user asks to turn a stable path or confirmed bug into a permanent
Playwright test, or the project already owns a Playwright suite:

- Use role/label/test-id locators, never CSS chains from the snapshot.
- Use web-first auto-retrying assertions on the same oracle defined above, not
  fixed sleeps.
- Isolate state per test: create data via API/UI setup or `storageState` for
  auth, not a shared manual session.
- One test proves one oracle; include the negative case that exposed the bug.
- Run the new test once and report the actual command output; never claim a
  passing suite without it.
