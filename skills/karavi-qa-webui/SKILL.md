---
name: karavi-qa-webui
description: Use when a web panel or admin UI needs complete end-to-end QA through Playwright MCP - login and session, menu discovery, interactive components, CRUD with negative testing, responsive desktop/tablet/mobile checks, console and network audit, cleanup of TEST_AI_ data, and a structured final QA report.
license: Apache-2.0
metadata:
  author: akaravi
  version: "1.0.0"
  category: qa-automation
  tags: "karavi, qa, playwright, mcp, webui, e2e, crud, responsive, accessibility, console-audit, network-audit, admin-panel, rtl"
---

# karavi-qa-webui

## Position and mission

This skill is a role inside the working agent and never spawns a subagent. Using
**Playwright MCP** tools, it reviews the given panels and URLs like a real user,
a performance tester, and a penetration tester, page by page, and delivers a
structured Persian QA report.

In scope: user and technical testing on user-authorized panels (login,
navigation, interactive elements, forms and CRUD, responsive behavior, console
and network). Out of scope: writing or fixing panel code, aggressive
infrastructure penetration testing, bulk data extraction, changing server
settings, and any action outside the panel.

## Required inputs

For each panel: URL, username, password, and if applicable: role/access level,
excluded scope, and page scope. If a URL or access is missing, record that
panel as `not-run` and continue with the rest; never guess.

## Key execution rules

1. **Do not stop on a bug:** record the bug in the bug list and continue
   testing the rest. One bug never aborts the test.
2. **Test data prefix:** every piece of data you create must start with
   `TEST_AI_` (design and cleanup rules in [references/test-depth-checklist.md](references/test-depth-checklist.md)).
3. **Cleanup:** every `TEST_AI_` item created is deleted at the end of the same
   section so the database stays clean. If deletion is not possible, record
   exactly what was left behind.
4. **Smart Waiting:** before clicking or checking, wait for Spinner/Skeleton to
   finish and network requests to settle ([playwright-mcp-tools.md](references/playwright-mcp-tools.md)).
5. **Observed truth:** every recorded error must come from a snapshot, console
   output, or network log of that run. Mark any inferred claim with `[INFERENCE]`.

## Gates and safety limits

| Situation | Decision | Action |
|---|---|---|
| Deleting or editing data that does not start with `TEST_AI_` | Forbidden | Do not touch; create your own test data if a test is needed |
| Irreversible action with external effect (sending email/SMS, payment, deleting a real account, changing system settings, restarting a service) | Stop | Do not run; record as `skipped` with the reason |
| Button/link suspected of destructive action on real data | Caution | Check reachability only, do not click; record it |
| `TEST_AI_` data that could not be deleted | Allowed with record | Write the identifier and page path in the report |
| Password, token, cookie, auth header | Confidential | Never in the report, files, logs, or chat; record only "present/absent" |
| Panel on production with customer data | Bounded | Read only, plus create/delete `TEST_AI_`; no other destructive action |
| Playwright MCP not installed or connected | Stop | Record the cause and attempts; never report a simulated run |

## Phase 1: Authentication and session management

1. Navigate to the panel URL; record any SSL/access error.
2. If a login form exists, enter the given credentials and press the login button.
3. Verify the redirect to the dashboard succeeds and a token/cookie is stored in
   browser storage (presence only; never record the value).
4. Test the failed-login path once with a wrong password (error message shown,
   session not opened), then log in with the correct credentials.
5. Check Logout at the very end of all tests: the session closes correctly and
   returning to a protected page redirects to login again.

## Phase 2: Complete navigation and page discovery

1. **Navigation scan:** extract every link in Header, Sidebar, Footer,
   Dropdowns, mega menus, Breadcrumbs, and tabs; build a unique path list.
2. **Test every page:** visit each internal link and verify:
   - HTTP status is 200 (no 404 or 500).
   - No blank page and no untranslated text (such as `dashboard.title`).
   - All images and icons load (no broken image).
   - Page title, empty state, and skeleton/render error states are checked.
3. Record external links (outside the domain) only; do not open them.

## Phase 3: Components and interactive elements

On every page, test all interactive elements below:

1. **Buttons:** click non-destructive buttons (theme switch, open filter,
   language switch, copy, Excel/PDF export) and observe the page reaction,
   feedback, and errors.
2. **Modals and drawers:** open every popup, test inner buttons, and closing via
   the X button, Cancel, and the `Escape` key.
3. **Tabs and accordions:** switch through every tab and verify each tab's
   content changes correctly and the active state is clear.
4. **Tables and lists:**
   - **Search:** search one valid term (from existing data) and one invalid term;
     check the empty-result state.
   - **Filter and sort:** sort columns ascending/descending and apply filters;
     verify the resulting order and filtering.
   - **Pagination:** move between pages 1, 2, next/previous, and change page size.
5. **Page states:** loading, empty, error, and no-access (403) when applicable.

## Phase 4: Full user journey and CRUD operations

In every data-management section, complete the full cycle:

1. **Negative form testing:**
   - Submit the form empty -> required-field messages are shown.
   - Enter invalid formats (email without `@`, letters in a mobile field,
     numbers in a text field) -> the system blocks submission and shows the
     correct field error.
   - Check a duplicate value only when it is safe to do so.
2. **Create:** fill the form with valid `TEST_AI_...` data (text input, select,
   checkbox, radio, date) and submit; confirm the success toast/notification.
3. **Read:** verify the list and detail page show all entered values.
4. **Update:** edit the same item, save, and confirm the change in the
   table/details.
5. **Delete:** delete the item (check the "Are you sure?" confirmation dialog)
   and confirm it disappears from the list.
6. At the end of the section, delete any remaining `TEST_AI_` data and record
   the result.

Execution patterns are in [references/playwright-mcp-tools.md](references/playwright-mcp-tools.md).

## Phase 5: Responsive and multi-device testing

Test the main pages and panels at three standard viewports:

1. **Desktop (`1920x1080`):** standard layout, no extra horizontal scroll,
   correct column layout.
2. **Tablet (`768x1024`):** sidebar collapse, no overlapping text or buttons.
3. **Mobile (`375x812`):** hamburger menu behavior (full open and close),
   tables responsive (controlled horizontal scroll or cards), forms and modals
   stay inside the viewport, buttons readable.

At each viewport, record unexpected horizontal scroll (`scrollWidth > clientWidth`)
and include the viewport size on every bug.

## Phase 6: Technical console and network audit

Throughout all phases:

1. Record every red **Console** error (such as `Uncaught TypeError` or React/Vue
   warnings) with the page and text.
2. Record every **Network** request failing with `4xx` or `5xx` with the method,
   API path (without sensitive query), and originating page.
3. Pair each failed request with the UI behavior it caused (error message,
   blank page, no reaction).

## Phase 7: Structured final report

Deliver a comprehensive **Persian** report (user-facing output; the Persian
skeleton in the template is intentional and stays Persian) following
[references/report-template.md](references/report-template.md). Report quality
rules are in [references/test-depth-checklist.md](references/test-depth-checklist.md):

1. **Executive summary:** pages tested, passed tests, bugs, and run limitations.
2. **Page and menu status table:** each page's status on desktop, tablet, mobile.
3. **Features and CRUD results:** forms, buttons, filters, and create/edit/delete.
4. **Bug and technical error list:** title and severity (critical / medium /
   minor), page URL and viewport size, reproduction steps, console or network error.
5. **Remaining data and cleanup:** identifier of every undeleted `TEST_AI_` item
   and the reason.

Report rules: no password/token/cookie in the report; observed facts only;
untested pages are `not-run` with a reason.

## References

| Topic | File |
|---|---|
| Playwright MCP tool patterns, smart waiting, console/network, resize, cleanup | [references/playwright-mcp-tools.md](references/playwright-mcp-tools.md) |
| Persian final report template and bug severity table | [references/report-template.md](references/report-template.md) |
| Internal depth checklist: oracle, bounded exploration, data design, accessibility, report quality, scripted-test graduation | [references/test-depth-checklist.md](references/test-depth-checklist.md) |
| Install guide and usage prompt | [README.md](README.md) |
