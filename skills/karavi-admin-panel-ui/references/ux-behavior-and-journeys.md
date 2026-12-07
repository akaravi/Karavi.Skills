# UX behavior and journeys

Sections 58–82 of the KAPU master prompt. These are cross-cutting and apply to
every page, component, action, state, and workflow.

## Universal UX (KAPU-UX-01)

Apply Nielsen's heuristics and human-centered design: visibility of system
status, match to the real world, user control and freedom, consistency and
standards, error prevention, recognition over recall, flexibility and
efficiency, aesthetic and minimalist design, help users recognize and recover
from errors, help and documentation.

Also: progressive disclosure, context preservation, discoverability,
learnability, memorability, efficiency, accessibility, and predictable feedback.
Prefer clarity over decoration. For each decision point state the user's goal,
expectation, next action, failure and recovery path, and cognitive effort.

## Behavior contract (KAPU-UX-02)

Every page, component, action, state, and workflow declares:

behavior ID, trigger, intent, preconditions, current state, input, permission,
validation, response, feedback, transition, success, failure, cancel, retry,
recovery, side effects, persistence, navigation, focus movement, accessibility,
responsive behavior, audit entry, and acceptance criterion.

Express it as a state machine plus Given-When-Then. A behavior with no failure
branch is unspecified, not implemented.

## Journeys (KAPU-UX-03)

For all 62 standards and every enterprise feature document persona, goal,
entry point, main path, alternative paths, decision points, optional steps,
failures, recovery, cancellation, completion, and post-completion.

Deliver journey map, task flow, sequence diagram, clickable demo, and executable
test. A journey without an executable acceptance path is documentation only.

## Beginner and professional modes (KAPU-UX-04)

Simple and professional variants exist for search, create, edit, and details:
guidance, quick and advanced actions, keyboard affordances, bulk operations, and
saved preferences.

Across mode switches preserve values, selection, query, filters, scroll, entity,
workflow, and dirty state. Mode is a presentation choice, never authorization.

## Cognitive UX (KAPU-UX-05)

Clear hierarchy, grouping, terminology, one primary action, contextual
secondary actions, smart defaults, and help at the point of need.

Avoid excessive modals and confirmations, ambiguous icons, technical error text,
unnecessary steps or fields, hidden mandatory actions, unexpected state changes,
repeated input, and memorized identifiers.

## Interaction model (KAPU-UX-06)

Define the applicable set for mouse, keyboard, touch, trackpad, and assistive
technology: click, double click, right click, hover, focus, blur, touch, long
press, swipe, drag, drop, keyboard, shortcuts, selection, scroll, zoom, expand,
collapse, undo, redo, cancel, retry.

Every essential function has an accessible alternative. Focus is restored on
completion and cancellation.

## Navigation and context (KAPU-UX-07)

Preserve list, search, tree, related, modal, and drawer context: query, filters,
sort, page and page size, selection, expanded rows and nodes, scroll, active
tab, view, and form mode.

Browser back and forward, stable URLs, breadcrumbs, recent and favorite pages
work. Stale state from another user, tenant, or authorization level is reset.

## Actions and risk (KAPU-UX-08)

Classify every action, then choose the interaction:

| Risk | Action class | Interaction |
|---|---|---|
| 0 | theme or filter change | direct, no confirmation |
| 1 | reversible order change | direct with undo |
| 2 | deactivate | proportionate confirmation |
| 3 | soft delete | confirmation or restore path |
| 4 | bulk delete | exact scope shown, confirmation |
| 5 | permanent delete | explicit typed or equivalent confirmation |
| 6 | sensitive permission change | enhanced confirmation |
| 7 | tenant-wide change | scope, impact, re-authentication where policy requires |
| 8 | critical system action | policy-based multi-step, re-authentication, audit |

Explain affected records, count, dependencies, reversibility, and recovery.
Avoid confirmation fatigue. Typed confirmation is used only where the
consequence justifies it.

## Feedback and recovery (KAPU-UX-09)

Immediate, inline, field-level, toast, snackbar, alert, center, determinate or
indeterminate progress, and partial success.

Each message states what happened, the impact, whether data is safe, and the
next step. Localized, accessible, actionable. No blame, no secrets, no fake
progress, no premature success.

Prevent errors through constraints, defaults, validation, duplicate detection,
dependency checks, permission checks, and conflict detection before they occur.

## Task-specific UX (KAPU-UX-10)

**Forms** — logical reading and field order; labels instead of placeholder-only
labels; help and examples; correct keyboard type; safe autocomplete; required
and optional markers; validation timing that is not premature; error summary and
focus; draft and dirty protection; mode preservation; no redundant entry.

**Search** — discoverability, explicit scope, suggestions, history, quick and
saved filters, query builder, chips, count, progress, cancel, refinement, and
recovery. Distinguish empty database, no matches, loading, error, incomplete,
and stale. Preserve advanced conditions explicitly across navigation.

**Lists** — separate selection from navigation; show bulk scope; preserve sort,
filter, page, size, columns, view, inline edit, expansion, and refresh; handle
last-row deletion and real-time change; no disruptive reorder while the user
works; show a new-data indicator instead of silently replacing rows.

**Trees** — distinguish selected, focused, expanded, and active node; keep
keyboard movement and drag alternatives; restore valid selection and expansion
after a mutation.

## Motion and onboarding (KAPU-UX-11)

Tokenized, meaningful motion for button, selection, focus, modal, drawer,
expansion, loading, success, error, drag, and state change. Honor reduced motion.
Motion never delays a task or distracts from it.

Help exists at first use, context, field, and page level: walkthroughs,
shortcut reference, searchable docs, discovery examples, empty-state guidance,
with skip, dismiss, restart, and remembered dismissal.

Every non-trivial page also carries a page-specific help button in the
breadcrumb row, opening an on-demand slide-over panel with the field
descriptions, the related standard code (for example `KAPU-022`), and the page's
keyboard shortcuts.

## UX measurement (KAPU-UX-12)

Define metric, target, methodology, participant type, dataset, limitations, and
actual result: task success, time, interactions, error rate, form completion,
abandonment, search success, learnability, memorability, discoverability,
recovery, satisfaction, CES, SUS, cognitive load.

Separate automated, heuristic, simulated, real-participant, and production
evidence. Never fabricate research. Telemetry is privacy-preserving and carries
no sensitive values.

## Shell, header and settings behavior (KAPU-SHELL)

The shell is one experience across every module, not per page:

- the same collapsible sidebar appears on every authenticated page, and its
  collapsed/expanded state survives navigation between modules and a reload
- the header notification center's unread counter is truthful and updates from
  the real source; opening it never navigates away from the current page
- a settings change (theme, language, direction, active organization, simulated
  role, Simple/Full) made on one page is reflected on the others without a
  reload and never resets in-progress input
- the page-context help button opens the page's field descriptions, its standard
  code, and its keyboard shortcuts without leaving the page (distinct from the
  Row-1 global Help/Documentation trigger)
- the three-row header collapses rather than overflows at every supported width
- the connectivity banner states the true sync status and offers re-sync only
  when operations are actually queued or failed

## UX showcase and acceptance (KAPU-UX-13)

Working demos for principles, interaction, behavior, journeys, task flows,
beginner/professional modes, cognitive UX, error prevention and recovery,
confirmations, feedback, navigation, forms, search, lists, trees, responsive,
motion, onboarding, and usability measurement. Isolate incorrect examples,
compare alternatives, and ship code, transitions, and acceptance criteria.

BDD acceptance set, at minimum:

- filtered list context restored after visiting details and returning
- mode switch retains entered input
- failed save retains values and focus
- offline draft status is visible and truthful
- direct unauthorized API call is rejected
- bulk scope is visible before execution
- mobile exposes every essential action
- keyboard-only form completion succeeds
- tenant switch isolates data and caches
- session recovery restores authorized context safely
- the notification center unread counter matches the real unread source
- a settings change persists across navigation between modules without resetting
  in-progress input
- the three-row header collapses without horizontal scroll at 320–820px
- table density, sticky header, and mobile card conversion preserve data and
  actions
- the page help panel opens, is keyboard navigable, and lists the standard code
- queued operations re-sync from the connectivity banner and report per-item
  results

Definition of Done additionally requires behavior documentation, journey
documentation, predictable navigation, context preservation, prevention and
recovery, feedback, accessible responsive interaction, beginner/professional
parity, permission correctness, tests, and a usability review.

Review the result as UX, HCI, cognitive, information-architecture,
accessibility, and usability experts, and as beginner, professional, mobile, and
keyboard-only users. Fix verified defects and document limitations.

Integrate this standard from architecture onward. Treating it as an optional
final phase is a defect, because behavior, journeys, and async boundaries decide
the component and data architecture.
