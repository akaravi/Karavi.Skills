# Page anatomy and layout

Every administrative page is composed from the same shell and the same action
placement rules. A page that invents its own arrangement is a defect unless a
recorded classification documents why.

## Shell

- application shell with persistent outer frame
- one unified global sidebar (`#kapu-global-sidebar`), collapsible and present on
  **every** authenticated page of every module (KAPU and NTK alike): `260px`
  expanded / `68px` collapsed on desktop `>=1024px`, an off-canvas drawer with a
  backdrop below `1024px`. It groups Core Modules and Identity/Auth Modules with
  a live connection indicator and a collapse toggle, and its state persists per
  user. A page that renders only a top header and no sidebar is a defect, because
  mixed navigation forces the user to re-orient between modules.
- a three-row header (see below) with product identity, tenant selector, search
  entry, the notification center, system-health indicators, theme and language
  switching, and the user menu
- footer with version, environment badge, and help entry
- skip-navigation link as the first focusable element
- global command palette bound to a configurable shortcut (`Ctrl+K`/`Cmd+K`
  default, never overriding a browser or OS critical shortcut)

## Header

The header is a three-row bar on every authenticated page (master prompt 06.1).

- **Row 1 — Top Utility Header (`<header>`, 56px, single-line):** the topmost
  row. Start side: mobile menu trigger plus screen title or brand mark. End side
  (top-left in RTL), in fixed order: compact language/direction icon toggle next
  to the theme toggle, the command-palette trigger (`Ctrl+K`/`Cmd+K`), the global
  Help and Documentation trigger (opens the searchable docs/help surface,
  `KAPU-062`), the notification center with its unread badge, and the logged-in
  user profile avatar at the far end with an online status dot. The avatar opens
  a popover with user name, email, active role, tenant, the active permissions
  summary, a link to the Profile page (`KAPU-045`), and Logout. The notification
  center (bell) shows the unread counter; see
  [states-and-feedback.md](states-and-feedback.md). Page-level tabs never live
  in Row 1; they belong inside `<main>` above the workspace content.
- **Row 2 — Operational Status and Mode Row (`KapuStatusRow`):** immediately
  below Row 1. Holds the system health bar, the async-region status indicator,
  the refresh control with its `Last Updated` timestamp, the Simple/Full mode
  toggle, the table density selector (Compact/Normal/Comfortable) on tabular
  screens, and the Dashboard Edit Mode toggle on dashboards.
- **Row 3 — Breadcrumb Navigation (`KapuBreadcrumbRow`):** immediately below
  Row 2, the hierarchical trail (`Home > Module > Current Page`). The
  page-context Help button sits at its trailing edge — it opens `KapuHelpDrawer`
  with the page's field descriptions, its related standard code, and its keyboard
  shortcuts, and is distinct from the Row-1 global Help/Documentation trigger
  (`KAPU-062`). The page title, description, and primary/secondary/context
  actions follow.
- The smart offline and sync banner (`#kapu-offline-banner`) is hidden when
  online and renders below Row 3 when offline or degraded, with the pending-queue
  count and a one-click sync.

Placement is logical and direction-aware: it flips with RTL/LTR rather than
being mirrored in duplicate markup. On mobile and tablet, the secondary controls
of rows 1 and 2 collapse into a single overflow menu so no supported width
produces horizontal scroll or crowding; see
[responsive-standard.md](responsive-standard.md).

Named shared shell components, implemented and tested centrally:
`KapuGlobalSidebar`, `KapuStatusRow`, `KapuBreadcrumbRow`,
`KapuNotificationCenter`, `KapuUserProfile`, `KapuCommandPalette`,
`KapuHelpDrawer`, `KapuOfflineBanner`, `KapuDensityControl`.

## Page regions, in order

1. breadcrumb row, carrying the per-page help button at its trailing edge (the
   page-help control that opens the contextual help panel)
2. page title and page description
3. primary action
4. secondary actions
5. contextual actions and the overflow "more actions" menu
6. help affordance tied to the standard it explains
7. search region
8. filter region, with active filter chips
9. status and notification region
10. content region
11. pagination or load-more, when the content is a list
12. footer

Loading, error, empty, permission, and unsaved-change indicators occupy the
content region; they never replace the shell.

## Action placement

Placement is logical, so it flips with direction rather than being mirrored by
duplicate markup.

| Action | Placement |
|---|---|
| Create | page header primary slot |
| Edit | page header primary or row action, never both without a reason |
| Delete | contextual, destructive emphasis, confirmation required |
| Save, Save and Close, Save and Continue, Save and Create Another | form action bar, sticky when the form scrolls |
| Cancel | adjacent to save, least emphasis, respects dirty state |
| Back | above the title, preserves list state and filters |
| Refresh | content toolbar, disabled while a load is in flight |
| Export, Import | content toolbar or list toolbar, permission-gated |
| Search | search region, submit on Enter, debounced while typing |
| Reset | filter region, clears chips and URL state together |
| More actions | overflow menu, keyboard reachable, permission filtered |

Destructive actions never share a visual weight with the primary action, and
permanent deletion requires explicit confirmation that states the consequence.

## Responsive shell variants

| Width band | Shell |
|---|---|
| small mobile | single column, sidebar as an off-canvas drawer, compact header, sticky primary action |
| large mobile | single column, collapsible sidebar, condensed toolbar |
| tablet | collapsible sidebar, two-column content where it stays readable |
| laptop and desktop | persistent sidebar, full toolbar, multi-column grids |
| ultra-wide and 4K | capped content width or additional columns, never stretched rows that break scanning |

## Contextual help panel

Every non-trivial page offers a page-context help button in the breadcrumb row.
It is distinct from the Row-1 global Help/Documentation trigger (`KAPU-062`):
the global trigger opens searchable product documentation, while this page-context
button opens a slide-over (drawer) panel, never a new page, containing:

- field-by-field descriptions for the page's form and filter fields
- the related standard code (for example `KAPU-022`) and its one-line meaning
- the keyboard shortcuts active on this page
- links to the full help page (KAPU-062) and the relevant journey

The panel is keyboard reachable, contains and restores focus, dismisses on
`Esc`, and is localized in both fa and RTL/LTR. The full help surface remains
KAPU-062.

## Page templates

Provide reusable templates rather than page copies:

- list page
- create and edit page
- details page
- dashboard page
- settings page
- tree or hierarchy page with a details pane
- workflow or approval page
- authentication page (login, recovery)
- system state page (access denied, not found, error, maintenance)
- help page

A template owns shell integration, region order, responsive behavior, and
action placement. A page supplies content, permissions, and data wiring only.

## System pages

- Login and password recovery: no shell navigation, accessible labels, visible
  focus, rate-limit and error feedback, no credential echo, no autocomplete
  suppression that breaks password managers.
- Authentication pages isolate the shell: login and unauthenticated routes
  (`_AuthLayout`) render **only** the centered authentication card on the clean
  background surface — no sidebar, no Row 1 header, no Row 2 status row, no Row 3
  breadcrumb, no notification bell, no user profile avatar, and no page-level tab
  bars (master prompt 06.1).
- Access denied, not found, error, maintenance: state the cause in
  user-facing language, provide the recovery action, and include a
  correlation identifier for support rather than a stack trace.
- Help and documentation: contextual, links to the standard it documents, and
  reachable from the page it explains.

## Verification

At every supported width: no overlapping text, no clipped dialog, no hidden
mandatory action, a working back path, a single visible primary action, and
correct placement under both RTL and LTR.
