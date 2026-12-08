# KAPU standard catalog

The 62 mandatory standards. Every one has a demonstration and a documentation
entry in the showcase, an acceptance test or a documented manual procedure, and
a traceability row. Not every action or state becomes a production page.

Classification vocabulary: **Page**, **Component**, **Action**, **State**,
**Layout**, **Behavior**, **Interaction**.

## 05.01 Data management

| ID | Standard | Classification | Primary reference |
|---|---|---|---|
| KAPU-001 | Data List | Page, Layout, Behavior | data-management |
| KAPU-002 | Create | Page, Behavior | data-management |
| KAPU-003 | Edit | Page, Behavior | data-management |
| KAPU-004 | Details | Page, Layout | data-management |
| KAPU-005 | Delete | Action, Behavior | states-and-feedback |
| KAPU-006 | Recycle Bin and Restore | Page, Action | data-management |
| KAPU-007 | Bulk Edit | Action, Interaction | data-management |
| KAPU-008 | Import | Page, Interaction, Behavior | data-management |
| KAPU-009 | Export | Action, Behavior | data-management |
| KAPU-010 | Duplicate | Action, Behavior | states-and-feedback |
| KAPU-011 | Revision History | Page, Component | security-permissions |
| KAPU-012 | Version Comparison | Component, Interaction | security-permissions |

## 05.02 Data organization

| ID | Standard | Classification | Primary reference |
|---|---|---|---|
| KAPU-013 | Category Tree | Component, Layout | hierarchy-and-views |
| KAPU-014 | Category List | Page, Layout | data-management |
| KAPU-015 | Category Create | Page, Behavior | data-management |
| KAPU-016 | Category Edit | Page, Behavior | data-management |
| KAPU-017 | Tag Management | Page, Component | data-management |
| KAPU-018 | Data Ordering | Interaction, Behavior | hierarchy-and-views |
| KAPU-019 | Relationship Management | Page, Interaction | hierarchy-and-views |
| KAPU-020 | Move and Merge | Action, Behavior | hierarchy-and-views |
| KAPU-021 | Hierarchy Management | Page, Behavior | hierarchy-and-views |

## 05.03 Data presentation

| ID | Standard | Classification | Primary reference |
|---|---|---|---|
| KAPU-022 | Table View | Layout, Behavior | data-management |
| KAPU-023 | Card View | Layout | data-management |
| KAPU-024 | Grid View | Layout | data-management |
| KAPU-025 | Tree View | Layout, Component | hierarchy-and-views |
| KAPU-026 | Calendar View | Layout, Component | hierarchy-and-views |
| KAPU-027 | Kanban View | Layout, Component, Interaction | hierarchy-and-views |
| KAPU-028 | Timeline View | Layout, Component | hierarchy-and-views |
| KAPU-029 | Map View | Layout, Component | hierarchy-and-views |
| KAPU-030 | Gallery View | Layout, Component | hierarchy-and-views |
| KAPU-031 | Content Preview | Component, Interaction | hierarchy-and-views |
| KAPU-032 | Advanced Search | Component, Interaction, Behavior | data-management |

## 05.04 Reporting and analytics

| ID | Standard | Classification | Primary reference |
|---|---|---|---|
| KAPU-033 | Dashboard | Page, Layout | schema-driven-ui |
| KAPU-034 | Data Report | Page, Layout | data-management |
| KAPU-035 | Analytics and Charts | Component, Layout | schema-driven-ui |
| KAPU-036 | Activity Report | Page | security-permissions |
| KAPU-037 | Audit Log | Page, Behavior | security-permissions |
| KAPU-038 | Error Log | Page, Behavior | states-and-feedback |
| KAPU-039 | System Health | Page, Component | states-and-feedback |

## 05.05 Administration

| ID | Standard | Classification | Primary reference |
|---|---|---|---|
| KAPU-040 | General Settings | Page, Behavior | schema-driven-ui |
| KAPU-041 | User Management | Page, Behavior | security-permissions |
| KAPU-042 | Role Management | Page, Behavior | security-permissions |
| KAPU-043 | Permission Management | Page, Interaction | security-permissions |
| KAPU-044 | Access Level Management | Page, Behavior | security-permissions |
| KAPU-045 | User Profile | Page, Layout | page-anatomy-layout |
| KAPU-046 | Notification Management | Page, Component | states-and-feedback |
| KAPU-047 | File Manager | Page, Component | component-library |
| KAPU-048 | Media Library | Page, Component | component-library |
| KAPU-049 | Workflow Management | Page, Behavior | schema-driven-ui |
| KAPU-050 | Approval and Publishing | Action, Behavior | schema-driven-ui |
| KAPU-051 | Task Management | Page, Layout | data-management |
| KAPU-052 | Menu Management | Page, Component | page-anatomy-layout |
| KAPU-053 | Localization Management | Page, Behavior | i18n-accessibility |

## 05.06 System pages and states

| ID | Standard | Classification | Primary reference |
|---|---|---|---|
| KAPU-054 | Login | Page, Behavior | page-anatomy-layout |
| KAPU-055 | Password Recovery | Page, Behavior | page-anatomy-layout |
| KAPU-056 | Access Denied | Page, State | states-and-feedback |
| KAPU-057 | Not Found | Page, State | states-and-feedback |
| KAPU-058 | System Error | Page, State | states-and-feedback |
| KAPU-059 | Empty State | State | states-and-feedback |
| KAPU-060 | Loading State | State | states-and-feedback |
| KAPU-061 | Maintenance Mode | Page, State | states-and-feedback |
| KAPU-062 | Help and Documentation | Page, Behavior | page-anatomy-layout |

## Cross-cutting standards

Each also has an ID-bearing documentation entry and test evidence:

- Universal page anatomy, all page templates and action placement.
- Design tokens, themes, and density.
- Responsive behavior across the supported viewport set and input modalities.
- Search, advanced search, saved views, and URL filter state.
- Create, edit, details, validation, and conflict handling in Simple and Full mode.
- Data list, pagination, sorting, selection, bulk scope, import, and export;
  sorting initiated on column headers with page size in the pagination area,
  and mobile infinite scroll pagination with an accessible fallback.
- Category tree and hierarchy integrity.
- The component library and its required states.
- The universal state system and the state simulator.
- Localization, RTL/LTR, and calendar/digit policy.
- Accessibility to WCAG 2.2 AA.
- Permissions, multi-tenancy, masking, and audit.
- Schema-driven UI, form builder, table builder, and dashboard builder.
- Workflow transitions, approvals, and invalid-transition rejection.
- Mock API contract, demo data, PWA, offline, and real-time behavior.
- Showcase, playground, source preview, API inspector, responsive,
  permission, and state simulators.
- Performance budgets, testing, visual regression, and traceability.

## Cross-cutting sub-IDs

The 62 numbered standards stay fixed. The prompt's sections 58–92 introduce
cross-cutting standards; section 06.1 defines the normative 3-row shell; and
sections 12.1–12.2 define list sorting/pagination and mobile infinite scroll.
Each gets stable sub-IDs so they are traceable like the
main catalog. Sub-IDs never renumber a main ID.

### UX and behavior

| ID | Standard | Prompt section | Primary reference |
|---|---|---|---|
| KAPU-UX-01 | Universal UX heuristics | 58 | ux-behavior-and-journeys |
| KAPU-UX-02 | Behavior contract and state machine | 59 | ux-behavior-and-journeys |
| KAPU-UX-03 | Journeys and task flows | 60 | ux-behavior-and-journeys |
| KAPU-UX-04 | Beginner and professional modes | 61 | ux-behavior-and-journeys |
| KAPU-UX-05 | Cognitive UX | 62 | ux-behavior-and-journeys |
| KAPU-UX-06 | Interaction model | 63 | ux-behavior-and-journeys |
| KAPU-UX-07 | Navigation and context preservation | 64 | ux-behavior-and-journeys |
| KAPU-UX-08 | Action risk classification | 65–66 | ux-behavior-and-journeys |
| KAPU-UX-09 | Feedback and error recovery | 67–68 | ux-behavior-and-journeys |
| KAPU-UX-10 | Task-specific UX: forms, search, lists, trees | 69–73 | ux-behavior-and-journeys |
| KAPU-UX-11 | Motion and onboarding | 74–75 | ux-behavior-and-journeys |
| KAPU-UX-12 | UX measurement and evidence | 76 | ux-behavior-and-journeys |
| KAPU-UX-13 | UX showcase and BDD acceptance | 77–82 | ux-behavior-and-journeys |

### Async, refresh, health, dashboard

| ID | Standard | Prompt section | Primary reference |
|---|---|---|---|
| KAPU-HEALTH-01 | Service registry and check strategy | 83 | async-health-and-refresh |
| KAPU-HEALTH-02 | Nine health states with semantic tokens | 83 | async-health-and-refresh |
| KAPU-HEALTH-03 | Monitoring failure vs service failure | 83 | async-health-and-refresh |
| KAPU-HEALTH-04 | Accessible header presentation and mobile aggregate | 83 | async-health-and-refresh |
| KAPU-HEALTH-05 | Authorized tooltip and details | 83 | async-health-and-refresh |
| KAPU-DASH-01 | Explicit View/Edit mode | 84 | async-health-and-refresh |
| KAPU-DASH-02 | Edit operations and grid constraints | 84 | async-health-and-refresh |
| KAPU-DASH-03 | Widget catalog and validated schema | 84 | async-health-and-refresh |
| KAPU-DASH-04 | Backend database as authoritative persistence | 84 | async-health-and-refresh |
| KAPU-DASH-05 | Save, cancel, reset, undo, dirty exit | 84 | async-health-and-refresh |
| KAPU-DASH-06 | User, tenant, and breakpoint isolation | 84 | async-health-and-refresh |
| KAPU-REFRESH-01 | Shared visible refresh control | 85 | async-health-and-refresh |
| KAPU-REFRESH-02 | Context preservation across refresh | 85 | async-health-and-refresh |
| KAPU-REFRESH-03 | Failure, stale data, and permission revocation | 85 | async-health-and-refresh |
| KAPU-REFRESH-04 | Optional auto-refresh policy | 85 | async-health-and-refresh |
| KAPU-REFRESH-05 | Refresh tokens and localization | 87–88 | async-health-and-refresh |
| KAPU-REFRESH-06 | Refresh demos, tests, and enforcement | 89–91 | async-health-and-refresh |
| KAPU-ASYNC-01 | Real async boundary per region | 86 | async-health-and-refresh |
| KAPU-ASYNC-02 | Region-owned state, no global loading flag | 86 | async-health-and-refresh |
| KAPU-ASYNC-03 | Dependency-aware bounded request coordination | 86 | async-health-and-refresh |
| KAPU-ASYNC-04 | Refresh all and partial failure | 86, 89 | async-health-and-refresh |

### Shell, header and platform polish

| ID | Standard | Prompt section | Primary reference |
|---|---|---|---|
| KAPU-SHELL-01 | Unified collapsible sidebar on every authenticated page | 06.1, 92 | page-anatomy-layout |
| KAPU-SHELL-02 | Header notification center with unread counter | 06.1, 92 | states-and-feedback |
| KAPU-SHELL-03 | Cross-page user settings synchronization | 29–30, 92 | design-tokens-themes |
| KAPU-SHELL-04 | Three-row header responsive collapse | 06.1, 07, 92 | responsive-standard |
| KAPU-SHELL-05 | Table row density switch | 06.1, 08, 92 | data-management |
| KAPU-SHELL-06 | Sticky table header and mobile row-to-card conversion | 06.1, 07, 12, 92 | data-management, responsive-standard |
| KAPU-SHELL-07 | Page help button and contextual help panel | 06.1, 92 | page-anatomy-layout, ux-behavior-and-journeys |
| KAPU-SHELL-08 | Connectivity and sync status banner | 06.1, 34–36, 92 | async-health-and-refresh, states-and-feedback |

### List sorting, pagination, and mobile scroll

| ID | Standard | Prompt section | Primary reference |
|---|---|---|---|
| KAPU-LIST-01 | Header-driven sorting and page-size placement | 12, 12.1 | data-management |
| KAPU-LIST-02 | Mobile infinite scroll pagination | 12, 12.2 | data-management, responsive-standard |

## Rules that keep the catalog honest

1. Every item has a stable ID, and IDs never get reused for a different meaning.
2. A demonstration exists for every standard, even when the standard is a state
   or an action rather than a page.
3. A requirement marked `NOT APPLICABLE` states why, covers the blast radius,
   and is never a shortcut around a MUST.
4. Counts reported to the owner are computed from the matrix, not estimated.
