# KAPU — Karavi Admin Panel UI/UX
## Enterprise UI / UX / Behavior — Consolidated Master Prompt

> One Standard. One Design. One Behavior. One Experience.

## راهنمای استفاده
این سند را در ریشه یک پروژه مستقل قرار دهید و به Agent دستور دهید تمام الزامات آن را در محدوده مجاز اجرا کند. ابتدا معماری و ماتریس پوشش را ایجاد کند، سپس پیاده‌سازی و تست را مرحله‌ای ادامه دهد. این سند مستقل از فریم‌ورک است؛ پیاده‌سازی مرجع می‌تواند از فناوری مناسب محیط استفاده کند. مستندات و کد انگلیسی، ارتباط با مالک فارسی و دمو دوزبانه باشد. نمودارهای Mermaid در GitHub و ویرایشگرهای سازگار قابل نمایش هستند.

## Master execution contract
Act as an autonomous principal software engineer, full-stack architect, UI/UX and interaction designer, security, accessibility, localization, performance, QA and documentation expert. Build a runnable enterprise reference system, not a static template. Every applicable requirement is MUST unless explicitly approved otherwise. Record blockers, evidence and alternatives. Never claim unexecuted tests passed. Never modify unrelated repositories, protected appsettings/environment configuration, deploy, incur costs or perform destructive external actions without authorization. Use synthetic data only. Do not select a distribution license without approval.

### Mandatory Karavi Skills
Inspect and apply karavi-prompt, karavi-folder, karavi-council, karavi-judge, karavi-7expert and karavi-rule. Verify CLI syntax and installation authorization; install missing skills globally where supported. For each skill use `npx -y skills add https://github.com/akaravi/Karavi.Skills --skill <skill> -g` after verifying syntax. Read actual instructions and record execution evidence or blockers.

## 00–05. Discovery, architecture and mandatory catalog
Inspect workspace, dependencies, licenses, conventions, frameworks and tests. Compare Angular, React, Vue, Blazor and ASP.NET Core for maintainability, RTL, accessibility, performance, security and integration. Document ADRs, risks, roadmap, architecture and traceability. Implement one reference framework, not all. Separate presentation, domain, application, API and storage. Classify each catalog item as page, component, action, state, layout, behavior or interaction; give every item a stable demo URL, documentation and tests.

### Data Management

| ID | Standard |
|---|---|
| KAPU-001 | Data List |
| KAPU-002 | Create |
| KAPU-003 | Edit |
| KAPU-004 | Details |
| KAPU-005 | Delete |
| KAPU-006 | Recycle Bin and Restore |
| KAPU-007 | Bulk Edit |
| KAPU-008 | Import |
| KAPU-009 | Export |
| KAPU-010 | Duplicate |
| KAPU-011 | Revision History |
| KAPU-012 | Version Comparison |

### Data Organization

| ID | Standard |
|---|---|
| KAPU-013 | Category Tree |
| KAPU-014 | Category List |
| KAPU-015 | Category Create |
| KAPU-016 | Category Edit |
| KAPU-017 | Tag Management |
| KAPU-018 | Data Ordering |
| KAPU-019 | Relationship Management |
| KAPU-020 | Move and Merge |
| KAPU-021 | Hierarchy Management |

### Data Presentation

| ID | Standard |
|---|---|
| KAPU-022 | Table View |
| KAPU-023 | Card View |
| KAPU-024 | Grid View |
| KAPU-025 | Tree View |
| KAPU-026 | Calendar View |
| KAPU-027 | Kanban View |
| KAPU-028 | Timeline View |
| KAPU-029 | Map View |
| KAPU-030 | Gallery View |
| KAPU-031 | Content Preview |
| KAPU-032 | Advanced Search |

### Reporting

| ID | Standard |
|---|---|
| KAPU-033 | Dashboard |
| KAPU-034 | Data Report |
| KAPU-035 | Analytics and Charts |
| KAPU-036 | Activity Report |
| KAPU-037 | Audit Log |
| KAPU-038 | Error Log |
| KAPU-039 | System Health |

### Administration

| ID | Standard |
|---|---|
| KAPU-040 | General Settings |
| KAPU-041 | User Management |
| KAPU-042 | Role Management |
| KAPU-043 | Permission Management |
| KAPU-044 | Access Level Management |
| KAPU-045 | User Profile |
| KAPU-046 | Notification Management |
| KAPU-047 | File Manager |
| KAPU-048 | Media Library |
| KAPU-049 | Workflow Management |
| KAPU-050 | Approval and Publishing |
| KAPU-051 | Task Management |
| KAPU-052 | Menu Management |
| KAPU-053 | Localization Management |

### System

| ID | Standard |
|---|---|
| KAPU-054 | Login |
| KAPU-055 | Password Recovery |
| KAPU-056 | Access Denied |
| KAPU-057 | Not Found |
| KAPU-058 | System Error |
| KAPU-059 | Empty State |
| KAPU-060 | Loading State |
| KAPU-061 | Maintenance Mode |
| KAPU-062 | Help and Documentation |

## 06. Universal page anatomy
Application shell, unified collapsible sidebar, strict 3-row top chrome, breadcrumb, title, description, primary/secondary/context actions, help, search/filter toolbar, content, status, pagination, footer, permission-aware controls and keyboard shortcuts. Standardize placement and behavior of create/edit/delete/save/cancel/back/refresh/import/export/search/reset/more. Use logical RTL/LTR positioning.

### 06.1 Standardized 3-Row Shell, Unified Sidebar & Auth Isolation (Normative)
1. **Unified Collapsible Global Sidebar (`#kapu-global-sidebar`)**: Persistent on all authenticated screens (`260px` expanded / `68px` collapsed on desktop `>=1024px`, off-canvas drawer with backdrop on `<1024px`). Groups Core Modules and Identity/Auth Modules with a live connection indicator and collapse toggle.
2. **Row 1 — Top Utility Header (`<header>`, 56px, single-line)**: Always the topmost row on authenticated pages. Start side: mobile menu trigger + screen title/brand mark. End side (top-left in RTL) in fixed order:
   - Compact Language/Direction icon button (`translate`, icon-only) paired directly beside the Theme toggle icon (`dark_mode`/`light_mode`).
   - Command Palette trigger (`Ctrl+K` / `Cmd+K`).
   - Global Help and Documentation trigger (`help`), opening the searchable docs/help surface (`KAPU-062`).
   - Notification Center (`KapuNotificationCenter`) with unread badge and recent-alerts popover.
   - Logged-in User Profile Avatar (`KapuUserProfile`) at the far end (top-left in RTL) with online status dot; clicking opens a popover displaying user name, email, active role, tenant, active permissions/grants summary, direct link to the Profile page (`KAPU-045`), and Logout.
   - Page-level tabs MUST NOT be placed inside Row 1 `<header>`; place page-level tabs inside `<main>` above the primary workspace content so Row 1 stays single-line.
3. **Row 2 — Operational Status & Mode Row (`KapuStatusRow`)**: Immediately below Row 1. Contains `KapuSystemHealthBar` (service status dots + detail popover), `KapuAsyncRegion` status indicator, `KapuRefreshButton` with `Last Updated` timestamp, `Simple / Full` mode toggle, table `Density` selector (`Compact` / `Normal` / `Comfortable`) on tabular screens, and `Dashboard Edit Mode` toggle on dashboard screens.
4. **Row 3 — Breadcrumb Navigation (`KapuBreadcrumbRow`)**: Immediately below Row 2, displaying the hierarchical trail (`Home > Module > Current Page`) with the page-context Help button at its trailing edge; it opens `KapuHelpDrawer` with the page's field descriptions, the related standard code, and the page's keyboard shortcuts, and is distinct from the Row-1 global Help/Documentation trigger.
5. **Smart Offline & Sync Banner (`#kapu-offline-banner`)**: Hidden when online; renders below Row 3 when offline/degraded with pending-queue count and one-click Sync.
6. **Isolated Login / Unauthenticated Pages (`KAPU-054` / `_AuthLayout`)**: Login pages MUST display **only** the centered authentication card on the clean background surface—omit the sidebar, Row 1 header, Row 2 status row, Row 3 breadcrumb, notification bell, user profile avatar, and any page-level tab bars.

## 07. Responsive standard
Test widths 320, 360, 375, 390, 414, 480, 576, 768, 820, 1024, 1280, 1366, 1440, 1920, 2560, 3840 px; portrait/landscape, touch/mouse/keyboard, zoom and text scaling. No unintended overflow, clipping, overlap or inaccessible actions. Adaptive menus, forms, charts, maps, trees, Kanban, calendar, media, dialogs, drawers, sticky form actions and mobile bulk actions. Controlled table scrolling and alternative cards; never remove essential features.
## 08. Design tokens
Central primitive and semantic tokens: Warm Ivory & Burnt Amber reference palette (`#FFF8F6` light background, `#FFFFFF` `surface-container-lowest`, `#FFF1EB`..`#F2DFD6` surface tiers, `#903F00` light primary / `#FFB68E` dark primary, `#545F73` secondary, `#005998` tertiary, `#DDC1B3` `outline-variant` 1px borders), success/error/warning/info/disabled/focus semantic roles, typography (`Noto Sans Arabic` bilingual UI + `Fira Code` monospace with `tabular-nums`), `4px` base spacing (`gutter-xs`..`section`), Sharp Technical geometry (`4px` default radius, `2px` dense badges, `9999px` status dots/avatars, flat tonal layering with zero glassmorphism), z-index, breakpoints, and `100ms`/`200ms` motion tokens. Machine-readable tokens (`tailwind.config.js` + CSS variables). Light/dark/system/high contrast, custom branding, compact/normal/comfortable density.
## 09. Search and filters
Every searchable entity has simple and advanced search using one query model. Simple: configurable fields, debounce, enter, clear, suggestions, history, quick filters, result counts, keyboard support. Advanced: nested AND/OR/NOT groups, equals/not equals, contains/not contains, starts/ends with, greater/less including equality, between, in/not in, null/not null, empty/not empty. Typed operators for text, number, boolean, date/time/range, enum, multiselect, tree, relations, status, tags, currency and metadata. Save/rename/delete/favorite/default searches, URL sharing without sensitive values, active chips, individual/all reset, apply/cancel, server filtering, cancellation, stale response protection, validation and recovery. Normalize Persian/Arabic letters, digits, Unicode, whitespace, ZWNJ and case appropriately. Preserve advanced conditions explicitly when switching modes.
## 10. Create and edit
Every applicable entity has simple/full create and edit. Simple contains required and frequent fields; full contains all authorized editable fields, relations, metadata, attachments, localization, publishing, workflow, custom and SEO fields where relevant. Preserve hidden values across modes. Page/modal/drawer/tabs/accordion/wizard/inline variants. Save, save-close, save-continue, save-new, draft, cancel, reset, restore initial, duplicate, preview, submit for approval. Client/server validation: required/type/length/range/pattern/cross-field/conditional/async/unique/business/file/permission. Inline errors, summary, help, accessible announcements, focus first invalid. Autosave safe drafts, dirty tracking, exit warning, dependencies, repeaters, defaults, read-only/disabled/field permissions, idempotency, concurrency conflict resolution, network recovery, upload progress/cancel/retry and secure preview. Never store sensitive drafts.
## 11. Details
Independent read-only simple/full views. Simple: title, image, ID, status, key fields, summary, creation date, quick actions. Full: authorized basic/extended fields, description, relationships, categories/tags, media, metadata, creator/editor/timestamps, revisions, audit, workflow, publishing and system information. Quick view, modal, drawer, standalone, print, copy field/ID/link, expandable sections, related navigation. Same source and permission policy for both modes.
## 12. Lists
Table/card/compact/grid variants. Server pagination first/previous/next/last/direct, page sizes, total/visible/selected counts, infinite scroll where appropriate, virtualization, lazy loading, single/multi sort, column visibility/resize/reorder/pin, sticky headers, grouping, expandable rows, nested details, inline editing, row/context actions, single/multiple/current-page/all-matching selection, clear selection, bulk actions, conditional styles/status, refresh/optional auto-refresh, saved preferences/views, print and CSV/XLSX/JSON/PDF export of selected/page/filtered/all authorized records. Exact bulk scope, partial failures and spreadsheet formula injection protection.

### 12.1 Sorting and Pagination Controls
For tabular lists, sorting MUST be initiated and indicated on the sortable column headers. Do not duplicate sorting controls in a separate toolbar above the rows. Each sortable header clearly communicates its sort affordance and current direction, supports keyboard and assistive technology, and allows the supported single- or multi-column sort behavior.

Place the page-size (rows per page) selector in the bottom pagination area, beside the pagination controls. Keep the current page and total-page/navigation information in that same area, and make the page-size choice available and understandable in all supported directions and responsive layouts. Do not place the page-size selector in the top list toolbar.

### 12.2 Mobile Infinite Scroll Pagination
On mobile list views, use infinite scroll pagination where appropriate: when the user approaches the end of the currently loaded items, asynchronously request the next server page and append it to the existing list without replacing already rendered items. On the web, use an `IntersectionObserver` sentinel where supported, with a threshold/root margin that starts loading before the user reaches a hard stop; disconnect or pause observation while a request is active and clean it up when the list is disposed. Preserve the existing desktop pagination behavior and controls.

Show a local loading indicator or skeleton at the end of the list while fetching; prevent concurrent duplicate page requests and deduplicate records by stable identity when pages overlap. Reject stale responses after query, filter, sort, tenant, or authorization context changes. Keep the current query, filters, search, sort, and loaded context consistent across appended pages. When opening an item and returning to the list, restore the prior scroll position and loaded items when valid; if the query context changed or restoration is impossible, reset to a clear, predictable list position.

Handle request failures inline at the list boundary, retain already loaded items, and provide an accessible Retry action. Detect the end of available data from the server paging contract and render a clear end-of-list state; do not repeatedly request beyond the last page. For large result sets, use virtual scrolling/windowing alongside pagination to bound rendered DOM and memory while preserving keyboard navigation, focus, and stable item identity.

Infinite loading must not be the only way to reach more items: provide an accessible Load More control or equivalent fallback for keyboard and assistive-technology users and where `IntersectionObserver` is unavailable. Announce loading, newly appended item counts, errors, and end-of-list status through appropriate live-region semantics without moving focus unexpectedly. This mobile behavior is additive and MUST NOT alter desktop pagination defaults or user preferences.
## 13. Trees and hierarchy
Configurable depth, multiple roots, parents/leaves, expand/collapse all, lazy loading, virtualization, search/highlight/ancestor expansion, single/multiple/checkbox/indeterminate selection, parent-child propagation, counts/icons/status/path, create/edit/delete/restore/duplicate node or subtree, move/change parent/merge/reorder, drag/drop and keyboard/touch alternatives, activate/deactivate, context menus, permission-aware actions, persistent selection/expansion. Prevent cycles, invalid depth, unauthorized/cross-tenant moves and accidental dependent deletion. Tree-only, tree+details/list/editor, drawer, selector and mobile hierarchy navigation.
## 14. Component library
Inputs: text, number, password, email, phone, URL, currency, percentage, masked, OTP, textarea, search. Selection: select, multiselect, autocomplete/async, tree select, checkbox/group, radio/group, switch, slider/range, transfer list, tags, rating, icon/color picker. Date/time: date/range/time/datetime/calendar Persian/Gregorian. Editors: rich text, Markdown, code, JSON, key-value, dynamic fields, repeater, signature, schema. Media: single/multiple file, image/gallery/video/audio upload, preview, picker, manager, progress, cropper. Location/address/map/coordinates. Navigation: sidebar/header/footer/breadcrumb/tabs/accordion/pagination/stepper/dropdown/context menu/command palette. Feedback: alert/toast/snackbar/tooltip/popover/badge/progress/spinner/skeleton/empty/error/confirmation. Display: table/grid/card/list/tree/timeline/calendar/Kanban/gallery/statistics/chart/key-value/description/avatar/status/activity/audit/diff. Containers: modal/drawer/panel/card/split/resizable/grid/stack/toolbar/form section. For each applicable component demonstrate default/hover/focus/active/selected/required/optional/disabled/read-only/error/warning/success/loading/empty/initial/long-content, RTL/LTR, themes, responsive, keyboard and screen reader behavior. Document properties/events/methods/composition/defaults/validation/accessibility/examples/anti-patterns.
## 15. States
Idle/initial/loading/skeleton/refreshing/success/empty/no results/error/warning/validation/denied/unauthorized/offline/reconnecting/timeout/retry/rate limit/dirty/conflict/session expired/partial success/maintenance/not found/deleted/archived/disabled/processing/uploading/downloading/cancelled/stale. Distinguish empty database, filtered empty, failure, unauthorized, incomplete and stale data. Appropriate icon/title/description/recovery/retry/help/accessible announcement. Deterministic simulator.
## 16. Localization
Persian and English, runtime RTL/LTR, Persian/Gregorian calendars, digits, currency, numbers, dates/times/timezones, pluralization, translated validation/errors/notifications/search/export/print. Mixed bidi text, logical CSS, long translations. Machine-readable dates and identifiers independent of localization.
## 17. Accessibility
WCAG 2.2 AA target: semantic HTML, labels/names/descriptions, ARIA, keyboard/tab order, visible focus/restoration/trapping, accessible tables/forms/trees/menus, drag alternatives, error announcements, contrast/non-color indicators, reduced motion, zoom, touch targets, skip links/live regions. Automated axe plus manual keyboard/screen reader checks; no unsupported compliance claims.
## 18–19. Security and tenants
Authentication, server-enforced RBAC and permissions at page/component/action/field/record/tenant/workflow level, simultaneous roles and dynamic levels, deterministic conflict rules. Demo SystemAdmin, SystemSupport, TenantAdmin, Agent, SiteUser, ContentEditor, ContentReviewer, ReadOnlyUser. Mask secrets, session expiry, audit, XSS/CSRF as applicable, secure upload, request validation, rate limits, safe errors, IDOR prevention. Mock authorization is not production security. Tenant selector, isolated users/roles/permissions/data/settings/branding/themes/dashboards/workflows/audit, cache and offline partitioning, direct-ID isolation tests. Never rely on hidden controls for authorization.
## 20–23. Schema engine and builders
Generate forms/details/lists/tables/search/filter/validation/groups/visibility/permissions/defaults from versioned validated JSON/YAML schemas for entity/field/form/table/search/filter/details/validation/permission/layout/workflow/dashboard. Field metadata: ID/type/label/help/placeholder/default/required/read-only/disabled/visible/searchable/filterable/sortable/exportable/sensitive/simple/full/order/group/validation/dependencies/conditions/permissions/localization/source/format. No arbitrary code execution. Form builder: drag/keyboard arrangement, groups/tabs/sections/wizard/responsive columns, configuration/validation/dependencies/permissions/modes, live/schema preview, import/export/save/duplicate/version/restore. Table builder: add/remove/reorder/resize/pin columns, types/formatters/visibility/permissions/sort/filter/search/actions/bulk/expansion/grouping/responsive/export, live preview/import/export/save/duplicate. Dashboard builder: add/remove/move/resize/reorder/configure widgets, responsive grid/templates/multiple dashboards/user and tenant permissions, save/restore/reset/import/export. Widgets KPI/statistics/line/bar/pie/donut/area/progress/activity/notifications/recent records/tasks/calendar/health/table/map/text/quick actions.
## 24–25. Workflow and audit
Visual workflow nodes/transitions/conditions/approval/rejection/assignment/comments/history/status/permissions/version/simulation. Draft → Submitted → Under Review → Approved → Published → Archived; rejected/returned/cancelled/reopened paths. API rejects invalid transitions. Audit create/update/delete/restore/user/tenant/permission/workflow/login/export/bulk events with ID/actor/tenant/entity/record/action/time/before/after/correlation/result. Search/filter/details/timeline/diff/revisions/authorized restore. Mask sensitive data; ordinary users cannot modify audit history.
## 26–28. Actions, import/export and feedback
Standardize create/edit/view/delete soft/permanent/restore/duplicate/archive/activate/deactivate/publish/unpublish/approve/reject/move/merge/import/export/print/copy/share/refresh/retry/cancel/bulk variants. Define permission/preconditions/input/confirmation/loading/success/error/partial failure/retry/audit/undo. Import CSV/XLSX/JSON with templates, mapping, preview, validation, duplicate detection, dry run, error report, progress/cancel/partial success/retry failed rows/summary. Export selected/page/filtered/all authorized and selected columns, CSV/XLSX/JSON/PDF/print. Notifications: toast/inline/alerts/center/read/unread/mark all/filter/preferences/progress/realtime/actionable. Localized actionable wording and correlation IDs, no stack traces.
## 29–30. Command palette and personalization
Ctrl+K/Cmd+K configurable, navigation/entity search/quick actions/recent/favorites/saved searches/theme/language/authorized tenant switch, keyboard and permission-aware results. Avoid OS/browser/language shortcut conflicts. Persist language/direction/calendar/timezone/theme/brand/font/density/sidebar/favorites/recent/searches/filters/views/columns/page size/default modes/dashboard/notifications/shortcuts/reduced motion. Individual/all reset, import/export preferences.
## 31–33. Mock API and data
Functional GET/POST/PUT/PATCH/DELETE, CRUD/pagination/search/filter/sort/bulk/import/export/upload/relations/hierarchy/permissions/tenant/workflow/audit/version/concurrency/validation/idempotency. HTTP 200/201/204/400/401/403/404/409/413/422/429/500/502/503/504. Configurable latency/random and deterministic failure/timeout/offline/partial failure/session expiry/permission/concurrent changes. OpenAPI contracts and replaceable API abstraction. Persistent backend database for dashboard settings; appropriate persistent storage for other demo data, localStorage only small non-sensitive preferences. Seed/reset entity/all with confirmation/migrations/import/export/reproducible random seed. Synthetic products/categories/brands/customers/users/roles/permissions/levels/organizations/tenants/articles/news/orders/items/transactions/files/images/media/tickets/messages/tasks/events/branches/locations/reports/settings/notifications/workflows/audit. At least 3 tenants, 30 users, 8 roles, 50 categories, 1000 products, 500 customers, 1000 orders, 100 each articles/tasks/tickets/events, 10000 audit events. Stress datasets 10k/100k/1M where appropriate, on demand. Persian/English/mixed, long/short, Unicode, missing values, statuses/deleted/archived/draft/published, deep hierarchy, relations/attachments/permissions. Local licensed/original media.
## 34–36. PWA, offline, realtime
Manifest/icons/installability/service worker/shell cache/offline fallback/update notification/versioned cache; document browser limits. Offline detection/indicator/safe cached authorized data/local drafts/appropriate pending queue/sync status/reconnect/retry/conflict resolution. No secrets or destructive/sensitive queue by default; partition user/tenant, no authorization bypass. Distinguish local/pending/synced/failed/conflict. WebSocket or SignalR working demo: create/update/delete/notification/workflow/task/dashboard events, connection/reconnect/dedup/order/stale handling. If backend unsupported, clearly label simulation and blocker.
## 37–43. Showcase and developer tools
Stable URLs and requirement IDs, searchable navigation across all standards, components, tokens/themes/layouts, security, tenant, workflows, states, localization, accessibility and docs. Playground changes properties/size/color/theme/direction/state/validation/disabled/read-only/required/default/source/width/density; live preview/config/schema/code/events/accessibility/usage and copy. Source examples minimal/full/config/schema/events/validation/permissions/responsive, accurate and copyable. API inspector method/URL/params/body/safe headers/status/response/duration/time/correlation/error/pagination, search/filter/clear/copy/safe replay/sanitized export; mask secrets. Responsive simulator actual viewport/container, custom width/height/orientation/zoom/RTL/LTR/themes. Permission simulator user/tenant/multiple roles/levels/field/record rules and allowed/denied pages/actions/fields, no bypass. State simulator deterministic loading/slow/empty/no results/validation/401/403/offline/timeout/server/rate limit/session/conflict/partial/maintenance/realtime disconnect and reset.
## 44–47. Performance, testing and UX edge cases
Optimize startup/routes/rendering/tables/trees/search/filter/sort/pagination/charts/images/API/memory/storage with lazy loading, splitting, virtualization, debounce, cancellation, cache, memoization, batching. Measure budgets, target LCP ≤2.5s, INP ≤200ms, CLS ≤0.1 where applicable; record hardware/browser/network/data/method, distinguish lab from field. Unit/component/integration/contract/E2E/acceptance/responsive/RTL/LTR/theme/accessibility/visual/performance/security/permissions/tenant/offline/PWA/realtime/import/export/workflow/concurrency tests. Playwright/axe/Lighthouse as appropriate, Chromium/Chrome/Edge/Firefox/WebKit availability documented. Risk-based matrix of modes/devices/directions/themes/permissions/states. Visual baselines deterministic data/time/animation, no automatic unexplained approval. UX: undo/help/tooltips/shortcuts/focus and scroll restoration/back/deep links/history/copy feedback/progress/cancel/retry/dirty/session/duplicate prevention. Test long text/titles/missing media/values/large numbers/deep trees/many selections/large files/slow network/concurrent updates.
## 48–57. Documentation, execution and acceptance
Create README, AGENTS, CHANGELOG, CONTRIBUTING, license decision record, docs, ADRs, src/components/templates/layouts/tokens/schemas/builders/showcase/mock-api/demo-data/localization/themes/assets/scripts/tests/reports. Adapt to actual framework; avoid redundant directories. Document each standard: ID/purpose/scope/entities/functional and nonfunctional requirements/anatomy/components/layout/simple/full/responsive/RTL/LTR/themes/accessibility/security/permissions/validation/API/states/offline/keyboard/touch/edge cases/journey/Mermaid/architecture/demo/examples/anti-patterns/acceptance/tests/limitations. Traceability machine and human readable: ID/priority/module/status/source/docs/demo URL/test ID/result/responsive/accessibility/RTL/LTR/security/limitations/acceptance. Status NOT STARTED/IN PROGRESS/IMPLEMENTED/TESTED/PASSED/FAILED/BLOCKED/NOT APPLICABLE; N/A requires justification, mandatory downgrade needs approval. Execute discovery → foundation → components → core data → hierarchy/presentation → schema/builders → enterprise → advanced → showcase → QA → documentation. Review/test/fix/update matrix each phase. Deliver runnable code, independent standard, tokens/components/templates/showcase/schema/builders/API/OpenAPI/persistent data/generator/tenant/permissions/workflow/audit/version/playground/code inspector/simulators/PWA/offline/realtime/tests/baselines/reports/install/build/run/integration/diagrams/limitations/acceptance. Final report counts requirements and tests, coverage from matrix, pages/components/templates/entities/records, responsive/direction/accessibility/security/performance findings, defects/debt/decisions/blockers/next steps, reproducible commands. Expert review using skills; never report 100% without evidence. Communicate Persian, technical files English. Proceed within authorized workspace, not merely plan.

## 58–82. UX, interaction and behavior — mandatory cross-cutting standards
### 58. Universal UX
Apply Nielsen heuristics, human-centered design, visibility of status, consistency, control/freedom, recognition over recall, progressive disclosure, context preservation, discoverability, learnability, memorability, efficiency, accessibility, error prevention/recovery and predictable feedback. Prefer clarity over decoration. Identify goal, expectation, next action, failure/recovery and cognitive effort for each decision.
### 59–60. Behavior and journeys
For every page/component/action/state/workflow define behavior ID, trigger, intent, preconditions, current state, input, permission, validation, response, feedback, transition, success/failure/cancel/retry/recovery, side effects, persistence, navigation, focus, accessibility, responsive behavior, audit and acceptance. Use state machines and Given-When-Then. For all 62 standards and enterprise features document persona, goal, entry, main/alternative paths, decisions, optional steps, failures, recovery, cancellation, completion and post-completion; journey maps, task flows, sequence diagrams, clickable demos and executable tests.
### 61–62. Beginner/professional and cognitive UX
Simple and professional modes for search/create/edit/details, guidance, quick/advanced actions, keyboard, bulk, saved preferences. Preserve values, selection, query, filters, scroll, entity, workflow and dirty state across modes. Mode is not authorization. Clear hierarchy, grouping, terminology, primary action, contextual secondary actions, smart defaults and help. Avoid excessive modals/confirmations, ambiguous icons, technical errors, unnecessary steps/fields, hidden mandatory actions, unexpected state changes, repeated input and memorized identifiers.
### 63–65. Interaction, navigation and actions
Define applicable click/double click/right click/hover/focus/blur/touch/long press/swipe/drag/drop/keyboard/shortcuts/selection/scroll/zoom/expand/collapse/undo/redo/cancel/retry for mouse, keyboard, touch, trackpad and assistive tech. Essential functions must have accessible alternatives. Restore focus. Preserve list/search/tree/related/modal/drawer context: query, filters, sort, page/size, selection, expanded rows/nodes, scroll, tab, view/form mode. Browser back/forward, stable URLs, breadcrumbs, recent/favorites. Reset stale/unauthorized cross-user/tenant state. Define intent, availability, risk, permissions, progress, confirmation, success/failure, cancel/retry/undo/redo, navigation/focus/audit. No unexpected redirects, duplicate submissions or unrelated blocking.
### 66–68. Risk, feedback and recovery
Risk 0–8: theme/filter direct; reversible order changes undo; deactivate proportionate confirmation; soft delete confirmation or restore; bulk delete exact scope; permanent delete explicit; sensitive permissions enhanced; critical system actions policy-based multi-step/re-authentication. Explain affected records/count/dependencies/reversibility/recovery. Typed confirmation only justified. Avoid fatigue. Feedback immediate/inline/field/toast/snackbar/alert/center/progress determinate or indeterminate/partial success. Clear localized accessible actionable messages: what happened, impact, data safety, next step. No blame, secrets, fake progress or premature success. Prevent errors via constraints/defaults/validation/duplicates/dependencies/permissions/conflicts/dirty detection/invalid transitions and hierarchy. Recover via retry/undo/restore/draft/correction/conflict resolution/resume/reconnect/re-auth/retry failed rows/version restore. Never discard valid input or blindly retry non-idempotent operations.
### 69–73. Task-specific UX
Forms: logical reading/field order, labels not placeholders, help/examples, keyboard type, safe autocomplete, required/optional, validation timing (not premature), error summary/focus, draft/dirty protection, mode preservation, no redundant entry. Search: discoverability/scope/suggestions/history/quick and saved filters/query builder/chips/count/progress/cancel/refinement/recovery; distinguish empty database/no matches/loading/error/incomplete/stale; preserve advanced conditions explicitly. Lists: separate selection and navigation, bulk scope, sort/filter/page/size/columns/view/inline/expansion/actions/refresh/back, last-row deletion and realtime changes; no disruptive reorder while working, new-data indicator. Trees: distinguish selected/focused/expanded/disabled/loading/empty/partial; paths, preserve expansion, safe move/merge/delete explanation and non-drag alternatives. Responsive UX: adapt task priorities, action placement, navigation, forms/search/filter/table/tree/dialog/drawer/keyboard/touch/focus/scroll; safe areas/mobile keyboard, no obscured fields or context loss on resize.
### 74–76. Motion, onboarding and UX measurement
Meaningful tokenized motion for button/selection/focus/modal/drawer/expansion/loading/success/error/drag/state; reduced motion, no delay/distraction. First-use/context/field/page help, walkthroughs, shortcut reference, searchable docs, discovery/examples/empty guidance, skip/dismiss/restart and remember dismissal. Define metrics, targets, methodology, participant type, dataset, limitations and actual results: task success/time/interactions/error/form completion/abandonment/search success/learnability/memorability/discoverability/recovery/satisfaction/CES/SUS/cognitive load. Separate automated, heuristic, simulated, real participant and production evidence; never fabricate research; privacy-preserving telemetry without sensitive values.
### 77–82. UX showcase, tests and acceptance
Dedicated working demos for principles, interaction, behavior, journeys, task flows, beginner/pro, cognitive UX, prevention/recovery, confirmations/feedback/navigation/forms/search/lists/trees/responsive/motion/onboarding/usability. Isolate incorrect examples; compare alternatives, provide code, transitions and acceptance. BDD tests: filtered list context restored after details; mode switching retains input; failed save retains values; offline draft status; direct unauthorized API rejected; bulk scope visible; mobile essential actions; keyboard-only form; tenant switch isolation; session recovery safely restores authorized context. Add UX/behavior docs, traceability and research report. Definition of done includes behavior, journey, predictable navigation, context, prevention/recovery, feedback, accessible responsive interaction, beginner/pro, permissions, tests and usability review. Review as UX/HCI/cognitive/information/accessibility/usability experts and beginner/pro/mobile/keyboard users. Fix verified defects, document limitations. Integrate from architecture onward, not optional final phase.

## 83. Global system health indicators
Header shows configurable relevant icons for web server/API/database/Redis/cache/file and object storage/RabbitMQ/broker/auth/identity/email/SMS/CDN/search/jobs/AI/WebSocket/SignalR/external/custom services. Registry metadata ID/localized name/type/icon/description/endpoint/enabled/order/interval/timeout/warning and critical thresholds/permissions/tenant/check strategy. States Healthy/Degraded/Unhealthy/Checking/Unknown/Maintenance/Disabled/Stale/Unauthorized with semantic tokens and non-color labels. Distinguish monitoring failure from service failure. Each icon has accessible name, tooltip, keyboard/touch and authorized click details; mobile aggregate expandable list with critical status discoverable. Tooltip: name/status/description/approved address/response time/last checked/success/failure/consecutive failures/freshness/error/maintenance. Details popover/drawer/page: actual availability and latency history, failures, results, dependencies, refresh and settings. Never expose private addresses, secrets or diagnostics without authorization. Independent async polling, manual refresh, timeouts, bounded concurrency, dedup/cancel/backoff/retry/stale protection/recovery/visibility awareness; never block startup/navigation or reload app. Backend aggregation where needed; allowlisted targets and SSRF prevention. Simulate all states independently.
## 84. Dashboard edit mode and database persistence
All dashboards explicit View/Edit toggle. View locks layout, retains widget functionality and local/all refresh. Edit supports add/remove/move/reorder/resize/duplicate/configure/title/approved source/filter/refresh interval/visualization/visibility/responsive layout/preview/undo/redo; drag/drop, resize handles, keyboard/touch alternatives, grid snap/collision/min/max constraints. Searchable simple/advanced widget catalog with categories/preview/description/permissions/config/default sizes/breakpoints; validated schemas, no arbitrary code. Save/cancel/reset/preview/undo/redo/add; explicit save, optional communicated autosave; dirty exit Save/Discard/Continue; cancel restores saved, reset authorized default. Backend database authoritative, not localStorage. Key UserId+TenantId+DashboardId, schema/config/concurrency version, breakpoint, widget IDs/instance IDs/positions/dimensions/order/visibility/settings/filters/titles/intervals/layout/preferences/created/modified. API get/create/update/reset/delete personal/get default; server authorization, validation, optimistic concurrency and isolation. Cross-device/session/restart persistence, desktop/tablet/mobile layouts and fallback without overwriting desktop on mobile. Deterministic system/tenant/role/user precedence; current permissions override saved config; removed/deprecated widgets/schema changes/invalid configs/missing sources/permission changes/tenant changes/conflicts and migration. Actual persistent mock backend demo for multiple users/tenants/dashboards and reset/conflicts.
## 85. Universal list refresh
Visible shared refresh icon in every list/table/grid/card collection toolbar, localized tooltip/name, keyboard/touch, loading/refreshing/disabled/error, last successful refresh, optional auto refresh. Fetch updated data without page reload; preserve simple/advanced search, filters, sort, page/size, columns/order/width/pin/grouping, expanded rows, valid selections, view, scroll, tab, tenant. Reconcile deleted/unauthorized records; nearest valid page if invalid. Keep authorized previous data during refresh, local indicator, reduced motion, dedup, stable layout/focus/scroll; no unrelated blocking. Failure retains safe data marked stale, actionable error/retry; revoked permissions remove protected data; never treat failure as empty. Optional manual/interval/event/realtime refresh, pause/defer when hidden/editing/bulk/dirty/offline/session expired. Distinguish list/page/widget/region/all scopes.
## 86. Independent asynchronous regions
All independently data-driven widgets/lists/tables/grids/charts/reports/trees/related/details/activity/audit/revisions/notifications/files/gallery/tabs/accordion/health/statistics/jobs have meaningful async boundaries (not static elements). Shared AsyncRegion: ID/title/source/dependencies/permissions/initial/lazy loading/manual/auto refresh/visible refresh icon/local indicator/error/empty/retry/cancel/last success/freshness/stale/offline/cache/timeout/interval/priority. Independent idle/loading/refreshing/success/empty/error/warning/stale/offline/timeout/cancelled/denied/reconnecting/partial states, no single global flag. Concurrent dependency-aware lazy prioritized bounded requests, dedup/shared cache/cancel/stale rejection/batching. Refresh only region and explicit dependencies; preserve navigation/inputs/scroll/focus/selection/filters/other states; no full reload/global blocking overlay. Initial skeleton vs refresh preserving content and layout. Local error boundaries and retry, safe stale data, full-page error only if meaningful use impossible. Request lifecycle start/complete/fail/cancel/timeout/retry/backoff/dedup/stale rejection/invalidation. Cancel on destruction/context change; reject previous tenant/user responses. Explicit dependency graph: product update list+stats, category change tree+selectors, layout save not widget data, health not business data. Refresh All respects permissions/dependencies/concurrency, partial failure reporting and local refresh remains.
## 87–91. Refresh UX, demos, tests and enforcement
Tokenize refresh icon/size/color/hover/focus/active/disabled/animation/duration/touch/tooltip/spacing. Localize Refresh/List/Widget/Section/All/Refreshing/Last Updated/Failed/Retry, unique accessible names. Communicate scope/progress/result/freshness, avoid routine background success toasts. Showcase health tooltip/details/simulator, dashboard modes/catalog/drag/resize/database/cross-device, list and widget refresh, AsyncRegion/Refresh All/partial failure/stale/concurrency/dependencies; actual API and inspector. Acceptance tests: healthy/degraded/unhealthy/stale statuses, failure isolation/navigation, authorized tooltip/mobile; dashboard add/remove/move/resize/config/cancel/save/reload/separate session/user/tenant/breakpoint isolation/unauthorized widget/conflict; list refresh preserves query/sort/page/selection/columns/no reload/failure/revocation/dedup; async parallelism/local refresh/error/retry/distinct initial vs refresh/stale rejection/tenant switch/partial all/cancellation/independent indicators/stable layout. Document health, dashboard persistence/API, refresh, async lifecycle/dependencies/failure isolation/UX and acceptance. Shared components KapuSystemHealthBar, KapuHealthIndicator, KapuHealthTooltip, KapuHealthMonitorService, KapuDashboard, KapuDashboardEditMode, KapuDashboardWidget, KapuWidgetCatalog, KapuDashboardLayoutService, KapuDashboardPreferenceService, KapuRefreshButton, KapuRefreshAllButton, KapuAsyncRegion, KapuAsyncState, KapuAsyncErrorBoundary, KapuDataFreshness, KapuRequestCoordinator, KapuQueryInvalidationService, KapuGlobalSidebar, KapuStatusRow, KapuBreadcrumbRow, KapuNotificationCenter, KapuUserProfile, KapuCommandPalette, KapuHelpDrawer, KapuOfflineBanner, KapuDensityControl. All applicable requirements implemented/documented/demoed/tested centrally.

## 92. Unified shell, header, notifications, settings sync, table density, contextual help and connectivity banner
Every authenticated page of every module (KAPU and NTK alike) uses one shell: a single persistent, collapsible sidebar present on **all** pages — never a mix of sidebar pages and header-only pages — with collapsed/expanded state persisted per user. The header is a three-row bar: row 1 identity (product, tenant/organization selector, global search entry, notification center, system-health indicators, theme/language switching, user menu), row 2 module navigation and module actions, row 3 breadcrumb, page help, title, description and page actions. Notification center: a bell icon with a numeric unread counter next to the profile avatar, opening a dropdown of system alerts, financial/approval confirmations and recent events, grouped by category, with per-item and mark-all read, filtering, timestamps and a link to the full center. User settings — theme (light/dark), language, direction (RTL/LTR), active organization/tenant, simulated role and Simple/Full mode — are stored once and synchronized across every page, so navigating between modules never resets them; they are applied at the shell before first paint. The three-row header collapses the secondary controls of rows 1 and 2 into a single overflow menu on mobile and tablet so no supported width produces horizontal scroll or crowding. Tables expose a row-density switch (compact/normal/comfortable) persisted per user, keep the header row fixed while the body scrolls, and convert rows to cards on mobile with every mandatory field and authorized action preserved. A page-context help button in the breadcrumb row (row 3) opens a slide-over with the page's field descriptions, the related standard code and its keyboard shortcuts; it is separate from the Row-1 global Help/Documentation trigger (`KAPU-062`). A non-blocking connectivity banner reports offline or unstable-service status together with a re-sync action for queued saved operations, and never blocks the page. Section 06.1 is the normative per-row detail; this section is the cross-cutting restatement and its sub-IDs in the standard catalog trace here.

## Architecture and flowcharts (normative reference)
### Architecture
```mermaid
flowchart TD
 A[Application Shell: Sidebar + 3-Row Header] --> B[Page Templates and UX Patterns]
 B --> C[Schema Engine and Builders]
 C --> D[Shared Components and AsyncRegion]
 E[Design Tokens and Localization] --> D
 D --> F[Request Coordinator]
 F --> G[Mock or Real API]
 G --> H[Authorization and Tenant Scope]
 H --> I[(Persistent Database)]
 H --> J[Audit and Workflow]
```
### Authenticated shell vs. isolated login layout
```mermaid
flowchart TD
 A{Authenticated Route?} -->|Yes| B[Unified Collapsible Sidebar]
 B --> C[Row 1: Title + Lang/Theme + Ctrl+K + Help + Notifications + User Profile]
 C --> D[Row 2: Health Bar + AsyncRegion + Refresh + Simple/Full + Density]
 D --> E[Row 3: Breadcrumb Navigation]
 E --> F[Main Workspace + Page-Level Tabs]
 A -->|No - Login / _AuthLayout| G[Clean Background Surface Only]
 G --> H[Centered Login Form Card]
```
### CRUD and form journey
```mermaid
flowchart TD
 A[List with saved context] --> B{Action}
 B -->|Create or Edit| C[Simple or Full form]
 C --> D[Preserve values across modes]
 D --> E{Valid and authorized?}
 E -->|No| F[Inline errors and focus]
 F --> C
 E -->|Yes| G[Submit once with version]
 G --> H{API result}
 H -->|Failure or conflict| I[Retain values and recover]
 I --> C
 H -->|Success| J{Selected save intent}
 J --> K[Return to restored list]
 J --> L[Continue editing]
 J --> M[Create another]
 B -->|Details| N[Simple or Full read-only view]
 N --> A
 B -->|Delete| O[Check dependencies and risk]
 O --> P[Confirm or reversible undo]
 P --> A
```
### Search
```mermaid
flowchart TD
 A[Simple search] <--> B[Advanced query builder]
 A --> C[Shared typed query]
 B --> C
 C --> D[Normalize and validate]
 D --> E[Cancel stale request and fetch]
 E --> F{Result}
 F -->|Records| G[Render count and active filters]
 F -->|No matches| H[Refine or reset]
 F -->|Error| I[Preserve query and retry]
```
### Hierarchy
```mermaid
flowchart TD
 A[Select node] --> B[Move or merge]
 B --> C[Check permission and tenant]
 C --> D{Cycle depth or dependency violation?}
 D -->|Yes| E[Reject and explain]
 D -->|No| F[Confirm scope]
 F --> G[Atomic API mutation]
 G --> H[Invalidate tree and selectors]
 H --> I[Restore valid selection and expansion]
```
### Dashboard persistence
```mermaid
sequenceDiagram
 participant U as User
 participant UI as Dashboard
 participant API as Backend
 participant DB as Database
 U->>UI: Enable Edit Mode
 UI->>API: Get personal layout
 API->>DB: Read user tenant dashboard version
 DB-->>UI: Layout via API
 U->>UI: Add move resize remove widgets
 U->>UI: Save
 UI->>API: Validated layout and version
 API->>DB: Authorized conditional update
 alt Conflict
 API-->>UI: 409 preserve draft and resolve
 else Saved
 API-->>UI: New version and View Mode
 end
```
### Health monitoring
```mermaid
flowchart TD
 A[Configured service registry] --> B[Bounded async checks]
 B --> C{Check outcome}
 C -->|Healthy| D[Healthy or degraded]
 C -->|Service failure| E[Unhealthy]
 C -->|Monitoring failure| F[Unknown or stale]
 D --> G[Header icon and tooltip]
 E --> G
 F --> G
 G --> H[Authorized details and retry]
```
### Async region state machine
```mermaid
stateDiagram-v2
 [*] --> Idle
 Idle --> Loading
 Loading --> Success
 Loading --> Empty
 Loading --> Error
 Success --> Refreshing
 Empty --> Refreshing
 Refreshing --> Success
 Refreshing --> Empty
 Refreshing --> Stale: Safe old data and failure
 Stale --> Refreshing: Retry
 Error --> Loading: Retry
 Loading --> Cancelled
 Refreshing --> Cancelled
 Cancelled --> Idle
 Success --> Denied: Permission revoked
 Refreshing --> Denied: Permission revoked
```
### Permission and tenant boundary
```mermaid
flowchart TD
 A[API request] --> B{Authenticated?}
 B -->|No| C[401]
 B -->|Yes| D{Tenant and record authorized?}
 D -->|No| E[403 or safe 404]
 D -->|Yes| F{Action and fields permitted?}
 F -->|No| E
 F -->|Yes| G[Validate and execute scoped operation]
 G --> H[Filter response and audit]
```
### Offline recovery
```mermaid
flowchart TD
 A[Connection lost] --> B[Show offline status]
 B --> C{Safe authorized draft?}
 C -->|No| D[Block unsafe operation]
 C -->|Yes| E[Store scoped local draft]
 E --> F[Reconnect and reauthorize]
 F --> G{Version conflict?}
 G -->|Yes| H[Resolve explicitly]
 G -->|No| I[Sync with idempotency]
 H --> I
 I --> J[Confirmed synchronized status]
```
### Delivery quality gate
```mermaid
flowchart TD
 A[Discovery and ADR] --> B[Implement phase]
 B --> C[Unit integration E2E and UX checks]
 C --> D[Responsive RTL accessibility security performance]
 D --> E{Acceptance evidence complete?}
 E -->|No| F[Fix or document blocker]
 F --> B
 E -->|Yes| G[Update traceability and docs]
 G --> H{All mandatory phases verified?}
 H -->|No| B
 H -->|Yes| I[Final expert review and delivery]
```

## راهنمای کامل اجرا و تحویل
1. پروژه مستقل ایجاد کنید یا مسیر مجاز موجود را به Agent بدهید. این فایل را در ریشه قرار دهید. Agent ابتدا وضعیت Git و فناوری را بررسی کند و تغییرات خارج از محدوده انجام ندهد.
2. از Agent بخواهید ابتدا README، AGENTS، ADR و ماتریس الزامات را بسازد و هر بند این سند را به شناسه قابل ردیابی تبدیل کند. برای ۶۲ استاندارد شناسه‌های موجود ثابت بمانند؛ برای UX و Async شناسه‌های فرعی تعریف شود.
3. پیاده‌سازی مرجع را مرحله‌ای انجام دهد؛ هر مرحله باید قابل اجرا و تست باشد. فرمان‌های واقعی نصب، اجرا، seed، reset، build و test را در README ثبت کند؛ فرمان فرضی ارائه ندهد.
4. ابتدا با داده دمو، لیست، فرم، جزئیات و درخت را در موبایل و دسکتاپ آزمایش کنید. سپس داشبورد را تغییر دهید و از مرورگر دیگری با همان حساب وارد شوید؛ چیدمان باید از بانک اطلاعاتی بازیابی شود.
5. در State Simulator یک ویجت را خراب کنید و بررسی کنید سایر بخش‌ها فعال بمانند. در Permission Simulator نقش و سازمان را تغییر دهید و عدم نشت اطلاعات را بررسی کنید. در API Inspector درخواست واقعی دمو و وضعیت پاسخ را ببینید.
6. برای انتقال به پروژه‌های واقعی، توکن‌ها، کامپوننت‌ها، قراردادهای API و الگوهای رفتار را استفاده کنید؛ Mock API را با backend واقعی جایگزین کنید. مجوزها و جداسازی داده باید در سرور واقعی نیز اجرا شوند.
7. گزارش نهایی باید شواهد تست، موارد مسدود، محدودیت‌ها و درصد پوشش واقعی را نشان دهد. تایید نهایی مالک جایگزین تست نیست.

### دستور کوتاه برای ارسال به Agent
> Read `references/master-prompt.md` in full. Treat it as the authoritative implementation specification. Verify Karavi Skills, inspect the authorized workspace, build a traceability matrix, implement the complete runnable reference system incrementally, execute acceptance tests and deliver evidence. Communicate with me in Persian. Do not stop at planning or static UI. Do not deploy or modify unrelated projects.

## END OF MASTER PROMPT
