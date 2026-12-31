# karavi-qa-webui

Full web and panel QA with Playwright MCP: login and session, menu and page
discovery, every interactive element, CRUD with negative testing, responsive
checks on desktop/tablet/mobile, console and network audit, cleanup of
`TEST_AI_` data, and a Persian final report with a bug severity table.

## Coverage

- Phase 1: authentication, dashboard redirect, session presence, failed login, logout
- Phase 2: full Header/Sidebar/Footer/Dropdown/Breadcrumb scan and 200/404/500,
  blank page, untranslated text, broken image checks
- Phase 3: buttons, modals and drawers (`Escape`/X), tabs and accordions, search,
  filter and sort, pagination and page size
- Phase 4: negative form testing, create, read, update, delete on `TEST_AI_...`
  data, and cleanup
- Phase 5: responsive at `1920x1080`, `768x1024`, `375x812`, including hamburger menu
- Phase 6: console errors and `4xx`/`5xx` network requests
- Phase 7: structured Persian final report

## Prerequisites

- A **Playwright MCP** server connected to the agent (or an equivalent browser
  controller in the host).
- User access to the target panels and authorization to create/delete `TEST_AI_`
  data in them.

## Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-qa-webui
```

## Usage

Invoke the skill and provide the URL and access for each panel. The block below
is an **intentional Persian user-facing prompt sample** (do not translate it);
you can hand it directly to the agent (fill in `[panel URL]`, `[username]`, `[password]`):

```text
طبق دستورالعمل و قوانین فایل SKILL.md مهارت karavi-qa-webui و با استفاده از
Playwright MCP، یک تست کاربری و فنی جامع (شامل تمام صفحات، منوها، دکمه‌ها،
فرم‌ها، عملیات CRUD و حالت‌های دسکتاپ، تبلت و موبایل) روی پنل‌های زیر انجام بده:

1. پنل اول (مثلاً ادمین):
- آدرس: [آدرس پنل اول]
- نام کاربری: [نام کاربری]
- رمز عبور: [رمز عبور]

2. پنل دوم (مثلاً کاربری):
- آدرس: [آدرس پنل دوم]
- نام کاربری: [نام کاربری]
- رمز عبور: [رمز عبور]

در پایان، گزارش کامل تمام باگ‌ها، مشکلات ریسپانسیو و خطاهای کنسول/شبکه را
طبق ساختار گزارش نهایی به من تحویل بده.
```

If the host has no automatic install, provide `SKILL.md` and the
`references/` files to the agent. Never store passwords in a message or write
them into the report; if the host cannot accept them, have the user log in
manually in the browser.

## Safety rules

- No data without the `TEST_AI_` prefix is ever created, edited, or deleted.
- Irreversible actions with external effect (email/SMS, payment, settings
  changes, account deletion) are not executed and are recorded as `skipped`.
- Passwords, tokens, cookies, and auth headers never enter the report, files, or chat.
- A bug does not stop the run: record it and continue; but if the tooling is
  unavailable, never fabricate a result.

## Output

A Persian report following [references/report-template.md](./references/report-template.md):
executive summary, page table x desktop/tablet/mobile, CRUD results, console
and network, bug list with severity and reproduction steps, and leftover data.

## Test depth checklist

To complete phases without external dependencies, the skill includes an
internal checklist in [references/test-depth-checklist.md](./references/test-depth-checklist.md):
explicit pass oracle, bounded exploration, test data design, accessibility and
cross-browser quick checks, report quality, and graduation of a confirmed
finding into a scripted Playwright test.

## Verification

This skill ships no scripts or automated tests; its output is an observation
report. Report validity depends on real Playwright MCP execution evidence and
cannot be statically verified.
