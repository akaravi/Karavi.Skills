# Page anatomy and layout

Every administrative page is composed from the same shell and the same action
placement rules. A page that invents its own arrangement is a defect unless a
recorded classification documents why.

## Shell

- application shell with persistent outer frame
- one unified main navigation and sidebar, collapsible and present on **every**
  authenticated page of every module (KAPU and NTK alike), with
  collapsed/expanded state persisted per user — a page that renders only a top
  header and no sidebar is a defect, because mixed navigation forces the user
  to re-orient between modules
- a three-row header (see below) with product identity, tenant selector, search
  entry, the notification center, system-health indicators, theme and language
  switching, and the user menu
- footer with version, environment badge, and help entry
- skip-navigation link as the first focusable element
- global command palette bound to a configurable shortcut (`Ctrl+K`/`Cmd+K`
  default, never overriding a browser or OS critical shortcut)

## Header

The header is a three-row bar on every authenticated page.

- **Row 1 (identity bar):** product identity, tenant/organization selector,
  global search entry, the notification center, system-health indicators, theme
  and language switching, and the user menu. The notification center (bell) sits
  next to the profile avatar and shows an unread counter; see
  [states-and-feedback.md](states-and-feedback.md).
- **Row 2 (module bar):** the primary navigation of the active module and its
  module-level actions.
- **Row 3 (page bar):** breadcrumb, the per-page help button, page title and
  description, and primary/secondary/context actions.

Placement is logical and direction-aware: it flips with RTL/LTR rather than
being mirrored in duplicate markup. On mobile and tablet, the secondary controls
of rows 1 and 2 collapse into a single overflow menu so no supported width
produces horizontal scroll or crowding; see
[responsive-standard.md](responsive-standard.md).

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

Every non-trivial page offers a page-help button in the breadcrumb row. It opens
a slide-over (drawer) panel, never a new page, containing:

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
- Access denied, not found, error, maintenance: state the cause in
  user-facing language, provide the recovery action, and include a
  correlation identifier for support rather than a stack trace.
- Help and documentation: contextual, links to the standard it documents, and
  reachable from the page it explains.

## Verification

At every supported width: no overlapping text, no clipped dialog, no hidden
mandatory action, a working back path, a single visible primary action, and
correct placement under both RTL and LTR.
