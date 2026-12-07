# States and feedback

## State system

Every surface implements the states that apply:

initial, idle, loading, skeleton, refreshing, success, empty, no-results,
error, warning, validation-error, access-denied, unauthorized, offline,
reconnecting, timeout, retry, rate-limited, unsaved-changes, conflict,
session-expired, partial-success, maintenance, not-found, deleted, archived,
disabled, processing, uploading, downloading, cancelled.

Differentiate explicitly: an empty database, empty filtered results, a failed
request, an unauthorized request, an unavailable service, incomplete data, and
stale cached data. Rendering one "no data" for all seven is a defect.

Every state provides: icon, title, description, recovery action, retry action
where appropriate, help link where appropriate, and an accessibility
announcement (live region, correct politeness, announced once).

## Action feedback

Every action shows idle, loading, progress, success, error, cancel, timeout, and
retry. The initiating control is locked while the action runs and always
unlocked at the end, including on error and on route change. Long actions expose
progress and cancellation. Duplicate clicks follow the idempotency policy.
Errors are localized, include copyable technical detail without secrets, and
carry a correlation identifier.

## Confirmations

Confirmation is required for destructive, irreversible, bulk over a threshold,
cross-tenant, or permission-altering actions. The dialog states the entity
count, the consequence, and whether the action is reversible. Confirmation is
never a substitute for server-side authorization.

## Notifications

Toast, inline, system alert, and notification center; read and unread; mark as
read and mark all; filtering; preferences; progress notifications; real-time
arrival; actionable notifications. Wording is consistent, never reveals stack
traces, and includes a correlation identifier for support.

The notification center is a header row 1 control: a bell icon next to the
profile avatar with a numeric unread counter, present on the first row of every
authenticated page. It opens a dropdown listing, at minimum, system alerts,
financial and approval confirmations, and recent events, grouped by category,
with per-item and mark-all read, category filtering, a timestamp, and a link to
the full notification page (KAPU-046). The counter reflects the real unread
source, is announced to assistive technology, and is never a decorative badge
that drifts from the underlying data.

## Unsaved changes, conflicts, and expiry

Unsaved-change warning blocks accidental navigation with a clear choice.
Conflict detection shows both versions and offers field-level resolution; it
never overwrites silently. Session expiry preserves the user's next intent and
restores it after re-authentication where safe, and never re-submits a
destructive operation automatically.

## Async regions and refresh

Every data-driven region owns `idle`, `loading`, `refreshing`, `success`,
`empty`, `error`, `warning`, `stale`, `offline`, `timeout`, `cancelled`,
`denied`, and `reconnecting`. A single global flag cannot represent these.

Refresh failure keeps the last authorized data, marks it `stale`, and offers
retry; it never becomes `empty`. Revoked permission removes the protected data
and shows `denied`. A successful refresh clears the local indicator without a
routine toast.

Transitions: `idle → loading → success | empty | error`; `success`/`empty →
refreshing → success | empty | stale`; `stale → refreshing` on retry;
`error → loading` on retry; `loading`/`refreshing → cancelled → idle`;
`success`/`refreshing → denied` when permission is revoked.

## System health

Header health indicators distinguish `Healthy`, `Degraded`, `Unhealthy`,
`Checking`, `Unknown`, `Maintenance`, `Disabled`, `Stale`, and `Unauthorized`.
`Unknown` and `Stale` mean the monitor failed, not that the service failed.
Each indicator has an accessible name, tooltip, keyboard and touch access, and
authorized detail view.

## Offline and degraded

Detect offline and online; show an indicator; cache only authorized data that
is safe to cache; keep local drafts without sensitive data; queue only
permitted, repeatable operations; show pending, synchronized, failed, and
conflict states distinctly. Cached data never bypasses current authorization,
and offline storage is partitioned by user and tenant.

Recovery sequence: connection lost → offline status shown → confirm the draft is
safe and authorized, otherwise block the operation → store a scoped local draft
→ reconnect and re-authorize → resolve any version conflict explicitly → sync
with an idempotency key → show a confirmed synchronized state. Unauthorized or
non-repeatable operations are never queued silently.

A non-blocking connectivity banner reports connectivity and sync status: whether
the app is offline, that the service is unstable or reconnecting, or that queued
operations are pending, failed, conflicted, or synchronized. When the queue is
non-empty or a sync failed, the banner carries a re-sync action for the stored
operations. It never blocks the page, never traps focus, is announced politely,
and hides itself once connectivity is restored and the queue drains. It never
reports a synchronized state it did not observe. See
[async-health-and-refresh.md](async-health-and-refresh.md).

## Simulators

State simulator activates any state deterministically without editing
application source. Permission simulator switches demo user, tenant, role set,
access level, and field/record permissions and shows allowed and denied pages,
actions, and fields. The responsive simulator resizes the real rendering
viewport — never a screenshot.

## Verification

For each in-scope surface: force loading, slow, empty, no-results, error,
unauthorized, offline, timeout, conflict, and partial success; confirm the
message, the recovery action, the live-region announcement, and that the
surface returns to a clean state afterwards.
