# Anti-patterns

Each entry: the shortcut, why it fails, and how a reviewer detects it.

| # | Shortcut | Why it fails | Detection |
|---|---|---|---|
| 1 | Static screenshot presented as a working screen | No interaction, no state, no accessibility | click-through attempt; DOM inspection |
| 2 | Non-functional button or menu item | Implies unavailable functionality | activate it; check for handler and network call |
| 3 | Per-page hardcoded colors and spacing | Breaks theme, density, contrast | grep for literal colors and px spacing in components |
| 4 | Duplicated component instead of the shared one | Divergent behavior and fixes | component inventory diff; two files for one concern |
| 5 | Loading and error handled by one generic banner | Users cannot tell empty from failed from denied | force each state; compare messages |
| 6 | Filters kept only in component state | Lost on back navigation, not shareable | navigate back; copy URL |
| 7 | "Select all" that silently means current page | Wrong bulk scope, data loss | read the scope label; run a bulk action after filtering |
| 8 | Export that ignores permissions or masking | Data leak | export as a restricted role; inspect cells |
| 9 | CSV export without formula-injection protection | Spreadsheet execution on open | export a cell starting with `=cmd` |
| 10 | Client-only permission checks | Trivial bypass | call the endpoint or route directly |
| 11 | Field hidden in UI but present in payload | Sensitive leak | inspect network response and export |
| 12 | RTL handled by `transform: scaleX(-1)` or duplicated CSS | Broken icons, text, numbers | render both directions; check bidi numbers and iconography |
| 13 | Technical inputs inheriting RTL | Reordered tokens, broken copy | focus an email/UUID field in fa locale |
| 14 | Hardcoded Persian or English string in a component | Locale drift, missing keys | grep for literal user-facing text |
| 15 | Persian digits stored as identifiers | Lookup and comparison failures | inspect persistence format |
| 16 | Locale date display used as a data key | Timezone and sort errors | compare stored instant with displayed value |
| 17 | Modal without focus containment or restoration | Keyboard trap or lost focus | keyboard-only open and close |
| 18 | Color as the only status signal | Inaccessible for color-blind users | inspect status rendering |
| 19 | Table that deletes columns at small widths | Mandatory data and actions disappear | run at 320px and enumerate actions |
| 20 | Drag-and-drop with no keyboard path | Inaccessible tree and kanban | attempt keyboard move |
| 21 | Advanced search operators not typed to field | Invalid queries reach the server | build an invalid operator and submit |
| 22 | Simple/Full mode switch losing entered values | Silent data loss | type in both modes and switch |
| 23 | Hidden field erased on submit | Silent data loss | edit one field, submit, diff the record |
| 24 | Auto-save writing sensitive fields locally | Credential/PII exposure | inspect local draft payload |
| 25 | Double submit creating duplicate records | Data corruption | double-click submit on a slow response |
| 26 | Bulk failure reported as full success | Lost work with false confidence | force a partial failure |
| 27 | Optimistic update with no rollback | UI diverges from server | force a failed mutation |
| 28 | Cached offline data bypassing authorization | Cross-role and cross-tenant leak | switch role or tenant while offline |
| 29 | Simulated real-time presented as production | False capability claim | read the documented limitation |
| 30 | Simulated permissions described as security | False security assurance | read the docs and the demo notes |
| 31 | Unbounded rendering of large datasets | Freeze | load 100k records |
| 32 | Charts with no text alternative | Inaccessible analytics | attempt screen reader access |
| 33 | Stack trace or internal path in a user-facing error | Information disclosure | force a server error |
| 34 | Confirmation dialog that omits the consequence | Accidental destructive action | read the dialog text |
| 35 | Requirement marked PASSED with no executed test | False completion | ask for the test ID and its run |
| 36 | Requirement silently dropped or downgraded | Broken standard | traceability matrix diff |
| 37 | Two navigation systems for the same surface | Confusion and drift | navigate the same target two ways |
| 38 | Page-local copy of the page template | Inconsistent anatomy and actions | compare region order across pages |
| 39 | Keyboard shortcut that collides with browser or OS | Broken navigation | test `Ctrl+K`-class shortcuts per platform |
| 40 | Demo data containing real personal information | Privacy breach | review dataset provenance |
| 41 | One global loading flag for the whole page | Unrelated regions block each other | break one region and use the rest |
| 42 | Static widget or card with no async boundary | Fake data or a frozen view | inspect network calls per region |
| 43 | Dashboard layout saved only in `localStorage` | Lost across devices and users | open a second browser with the same account |
| 44 | Refresh that resets filters, sort, page, or selection | User loses context | refresh after filtering and paging |
| 45 | Failed refresh rendered as empty results | Wrong conclusion, lost trust | force a refresh failure |
| 46 | Monitoring failure reported as service outage | False incident | block the health check, read the state |
| 47 | Service outage reported as healthy | False confidence | fail one dependency |
| 48 | Background refresh success toast on every poll | Notification noise | observe an idle dashboard |
| 49 | `Refresh all` reporting success when one region failed | Hidden partial failure | fail one region only |
| 50 | Section 58–92 UX/shell with no behavior contract | Untestable interaction | ask for trigger and failure branch |
| 51 | Confirmation on every action | Confirmation fatigue | audit the risk levels |
| 52 | Motion or animation that ignores reduced motion | Accessibility failure | enable reduced motion |
| 53 | Sidebar of a different shape per page, or header-only pages | Re-orientation between modules | compare shell across modules |
| 54 | Three-row header that overflows or scrolls horizontally at small widths | Broken mobile navigation | open the header at 320px |
| 55 | Notification counter not backed by the real unread source | Misleading attention | compare the badge with the data |
| 56 | A settings change that resets on navigation or drops in-progress input | Lost user context | change theme or direction, then navigate |

## Reviewer's default questions

1. Which KAPU ID does this surface implement?
2. Which states did you force, and where is the evidence?
3. Does it work at 320px, 1440px, and 200% zoom?
4. Does it work in fa/RTL and en/LTR?
5. Which role saw what, and how was it enforced?
6. Which test ran after the last change?
