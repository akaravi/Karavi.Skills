# Async regions, refresh, health, and dashboard persistence

Sections 83–92 of the KAPU master prompt. These govern independently loaded
regions, refresh behavior, system health, dashboard edit persistence, and the
shell connectivity/sync banner.

## System health indicators (KAPU-HEALTH)

The header shows configurable indicators for web server/API, database,
Redis/cache, file and object storage, RabbitMQ or another broker, auth/identity,
email, SMS, CDN, search, jobs, AI, WebSocket/SignalR, external, and custom
services.

Registry metadata per service: ID, localized name, type, icon, description,
endpoint, enabled, order, interval, timeout, warning and critical thresholds,
permission, tenant, and check strategy.

States: `Healthy`, `Degraded`, `Unhealthy`, `Checking`, `Unknown`,
`Maintenance`, `Disabled`, `Stale`, `Unauthorized`. Each uses semantic tokens
and a non-color label.

Distinguish a **monitoring failure** (check could not run → `Unknown` or
`Stale`) from a **service failure** (`Unhealthy`). Reporting a monitoring
failure as an outage, or an outage as healthy, is a defect.

Every icon has an accessible name, tooltip, keyboard and touch access, and an
authorized click-through to details. On mobile, an aggregate expandable list
keeps the critical status discoverable.

Tooltip: name, status, description, approved address, response time, last
checked, success and failure counts, consecutive failures, freshness, error, and
maintenance window. Details in a popover, drawer, or page: actual availability
and latency history, failures, check results, dependencies, refresh, and
settings.

Never expose private addresses, secrets, or diagnostics without authorization.
Polling is independent and asynchronous: manual refresh, timeouts, bounded
concurrency, deduplication, cancellation, backoff, retry, stale protection,
recovery, and visibility-awareness (pause when hidden). Health polling never
blocks startup or navigation and never reloads the app. Backend aggregation is
used where needed; targets are allowlisted and SSRF is prevented. Every health
state is independently simulatable.

## Dashboard edit mode and persistence (KAPU-DASH)

Every dashboard has an explicit `View` / `Edit` toggle. View mode locks layout
while keeping widget functionality and both local and all-region refresh.

Edit mode supports add, remove, move, reorder, resize, duplicate, configure,
title, approved data source, filter, refresh interval, visualization,
visibility, responsive layout, preview, undo, and redo. Drag and drop, resize
handles, keyboard and touch alternatives, grid snap, collision handling, and
min/max constraints are all required.

The widget catalog is searchable with simple and advanced search, categories,
preview, description, permissions, configuration, default size, and
breakpoints. Widget configuration is a validated schema and never executes
arbitrary code.

Save, cancel, reset, preview, undo, redo, and add are explicit. Autosave is
optional and must be communicated. Dirty exit offers Save / Discard / Continue.
Cancel restores the saved layout; reset restores the authorized default.

**Persistence:** the backend database is authoritative for dashboard layout and
settings — not `localStorage`. The record is keyed by
`UserId + TenantId + DashboardId` and stores schema and configuration version,
concurrency version, breakpoint, widget instance IDs, positions, dimensions,
order, visibility, settings, filters, titles, intervals, layout, preferences,
and timestamps.

API surface: get, create, update, reset, delete personal; get default. The
server enforces authorization, validation, optimistic concurrency, and
isolation. Layout survives a cross-device session and a restart. Desktop,
tablet, and mobile layouts are stored separately; a mobile layout never
overwrites the desktop layout. Precedence is deterministic: system, then
tenant, then role, then user, with current permissions overriding a saved
configuration.

## Universal list refresh (KAPU-REFRESH)

Every list, table, grid, and card collection shows a visible shared refresh
control in its toolbar. It has a localized tooltip and accessible name,
keyboard and touch access, and `loading`, `refreshing`, `disabled`, and `error`
states, plus last successful refresh time. Auto-refresh is optional and
interval-driven.

Refresh fetches updated data without a page reload and preserves: simple and
advanced search, filters, sort, page and page size, column order, width, pin,
grouping, expanded rows, valid selections, view, scroll, tab, and tenant.

Reconcile deleted or unauthorized records; when the current page becomes
invalid, move to the nearest valid page. Keep authorized previous data visible
during refresh with a local indicator, reduced motion where requested,
deduplicated requests, and stable layout, focus, and scroll. Refresh never
blocks unrelated regions.

On failure, keep safe data marked `stale` with an actionable error and retry.
Revoked permission removes protected data immediately. Never render a failed
refresh as an empty result.

Refresh scope is explicit: list, page, widget, region, or all. Optional triggers
are manual, interval, event, and real-time. Refresh is paused or deferred while
the region is hidden, being edited, running a bulk action, dirty, offline, or
the session is expired.

## Independent asynchronous regions (KAPU-ASYNC)

Every independently data-driven widget, list, table, grid, chart, report, tree,
related panel, details section, activity feed, audit view, revision list,
notification list, file or gallery view, tab, accordion, health indicator,
statistics card, and job view has a real async boundary. A static element that
masks a data source is not an async region.

The shared `AsyncRegion` declares: ID, title, source, dependencies, permissions,
initial policy, lazy policy, manual and auto refresh, visible refresh control,
local indicator, error, empty, retry, cancel, last success, freshness, stale,
offline, cache, timeout, interval, and priority.

Each region owns its own `idle`, `loading`, `refreshing`, `success`, `empty`,
`error`, `warning`, `stale`, `offline`, `timeout`, `cancelled`, `denied`, and
`reconnecting` state. A single global loading flag is a defect.

Requests are dependency-aware, lazy where declared, prioritized, bounded,
deduplicated, shared-cache aware, cancellable, stale-response rejecting, and
batched. Refreshing one region never re-renders or resets another region's
valid state.

An initial load shows a skeleton; a refresh keeps the content and layout. Errors
are contained in a local boundary with retry and safe stale data; a full-page
error appears only when the view cannot be used at all. The request lifecycle
records start, complete, fail, cancel, timeout, retry, backoff, duplicate,
stale rejection, and invalidation. Cancellation happens on destruction or
context change, and a late response from a previous tenant or user is rejected.
The dependency graph is explicit (for example, a product update invalidates the
list and its statistics; a category change invalidates the tree and its
selectors).

`Refresh all` refreshes in dependency order, reports partial failure per
region, and never reports total success when one region failed.

## Connectivity and sync banner (KAPU-SHELL-08)

A single non-blocking banner, owned by the shell, reports connectivity and sync
status: online/offline, unstable service or reconnecting, and the state of the
queued-operations queue (`pending`, `failed`, `conflict`, `synchronized`). When
the queue is non-empty or a sync failed, the banner offers a re-sync action that
replays the stored, permitted, repeatable operations with their idempotency keys
and reports per-operation results.

The banner is a shell-level async region, never a global loading flag: it does
not block other regions, does not steal focus, is announced politely, and hides
itself once connectivity is restored and the queue drains. It distinguishes an
unknown connectivity/monitoring state from a confirmed failure and never reports
a success it did not observe. Cached data shown while offline is partitioned by
user and tenant and never bypasses current authorization.

## Named shared components

The normative component set for this reference:

`KapuSystemHealthBar`, `KapuHealthIndicator`, `KapuHealthTooltip`,
`KapuHealthMonitorService`, `KapuDashboard`, `KapuDashboardEditMode`,
`KapuDashboardWidget`, `KapuWidgetCatalog`, `KapuDashboardLayoutService`,
`KapuDashboardPreferenceService`, `KapuRefreshButton`, `KapuRefreshAllButton`,
`KapuAsyncRegion`, `KapuAsyncState`, `KapuAsyncErrorBoundary`,
`KapuDataFreshness`, `KapuRequestCoordinator`, `KapuQueryInvalidationService`.

They are implemented, documented, demonstrated, and tested centrally; a page
composes them and never re-implements their behavior.

## Refresh UX, demos, and enforcement (KAPU-REFRESH, KAPU-ASYNC)

Tokenize refresh icon, size, color, hover, focus, active, disabled, animation,
duration, touch size, tooltip, and spacing.

Localize `Refresh`, `List`, `Widget`, `Section`, `All`, `Refreshing`,
`Last Updated`, `Failed`, and `Retry`, each with a unique accessible name.
Communicate scope, progress, result, and freshness. Routine background success
does not raise a toast.

Showcase covers: health tooltip and details plus a simulator; dashboard modes,
catalog, drag, resize, database persistence, and cross-device restore; list and
widget refresh; `AsyncRegion`; `Refresh all`; partial failure; stale data;
concurrency; dependencies — all against the actual API, visible in the
inspector.

Acceptance tests, at minimum:

- healthy, degraded, unhealthy, and stale health render correctly
- one region failure does not block navigation or other regions
- health tooltip and mobile aggregate respect permission
- dashboard add/remove/move/resize/configure/cancel/save/reload succeed
- layout restores in a separate session, user, and tenant
- breakpoint layout and unauthorized widget are handled
- refresh preserves query, filters, sort, page, selection, and scroll
- refresh failure keeps stale data with a retry path
- concurrent refresh deduplicates and rejects stale responses
- region-level permission revocation removes the protected data only
