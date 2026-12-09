# karavi-admin-panel-ui

The Karavi administration UI standard — **Karavi Admin Panel Ui Ux (KAPU)** — as an agent skill. It turns
the bundled specification into a decision core plus on-demand references, so an
agent can apply it to a real admin surface. The specification ships inside the
skill, so the install is self-contained.

Applies to admin panels, CMS, CRM, ERP, SaaS consoles, e-commerce back offices,
and internal business applications.

## What it owns

- the 62 mandatory KAPU standards and their classification
- design tokens (Warm Ivory and Burnt Amber reference palette), themes, and
  density
- page anatomy, layout, templates, and action placement
- the normative 3-row shell (master prompt 06.1): unified collapsible sidebar,
  row-1 utility header, row-2 status/mode row, row-3 breadcrumb, and auth-layout
  isolation
- responsive behavior across 16 widths and every input modality
- the component library and its required states
- lists, search, advanced search, create, edit, details, import, export
- category trees, hierarchy, ordering, and the alternate data views
- loading, empty, error, permission, conflict, offline states and feedback
- schema-driven UI, form builder, table builder, dashboard builder, workflow UI
- permissions, multi-tenancy, masking, audit, and versioning
- fa/en localization, RTL/LTR, calendars, digits, and WCAG 2.2 AA accessibility
- UX heuristics, behavior contracts, journeys, cognitive UX, action risk, motion,
  onboarding, and UX measurement evidence (sections 58–82)
- system health indicators, dashboard View/Edit mode with database persistence,
  universal list refresh, and independent async regions (sections 83–91)
- unified shell with a collapsible sidebar and three-row header, the header
  notification center, cross-page settings synchronization, responsive header
  collapse, table density/sticky header/card conversion, per-page contextual
  help, and the connectivity and sync banner (sections 06.1 and 92)
- tests, visual baselines, performance budgets, traceability, Definition of Done
- discovery, architecture, phases, deliverables, and the acceptance report

It does not plan (that is `karavi-council`), does not issue an acceptance verdict
(that is `karavi-judge`), and does not deploy or mutate Git.

## Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-admin-panel-ui
```

## Use

```text
/karavi-admin-panel-ui Review the product list page against KAPU: list, search,
advanced filters, bulk scope, export permissions, 320px and 1440px, fa/RTL.
```

```text
/karavi-admin-panel-ui Implement KAPU-002 and KAPU-003 in Simple and Full mode for the
article entity, using the shared component library and semantic tokens.
```

An agent that loads the skill cites the KAPU IDs it covers, the classification,
the reference used, and the traceability status — `PASSED` only with executed
evidence.

## Files

```text
karavi-admin-panel-ui/
├── SKILL.md        decision core: routing, baseline, citation contract, review table
├── README.md       this file
├── LICENSE
└── references/
    ├── standard-catalog.md       the 62 standards plus list/UX/async/shell sub-IDs
    ├── master-prompt.md          the bundled authoritative specification (00-92)
    ├── design-tokens-themes.md   tokens, primitives vs semantics, themes, adapters
    ├── page-anatomy-layout.md    shell, regions, action placement, page templates
    ├── responsive-standard.md    widths, devices, tables, views, verification
    ├── component-library.md      inventory, states, docs, technical inputs
    ├── data-management.md        list, search, create, edit, details, import, export
    ├── hierarchy-and-views.md    tree, ordering, relationships, calendar/kanban/map
    ├── states-and-feedback.md    state system, async region states, health, offline
    ├── ux-behavior-and-journeys.md  UX heuristics, behavior, journeys, risk, metrics
    ├── async-health-and-refresh.md  health bar, dashboard persistence, refresh, async
    ├── schema-driven-ui.md       engine, field metadata, builders, workflow, audit
    ├── security-permissions.md   RBAC, field/record/tenant, masking, isolation
    ├── i18n-accessibility.md     fa/en parity, RTL/LTR, technical inputs, WCAG
    ├── quality-evidence.md       matrix, tests, visual regression, performance, DoD
    ├── delivery-roadmap.md       phases, mock API, demo data, deliverables, report
    ├── anti-patterns.md          prohibited shortcuts and their detection
    ├── coverage-matrix.md        prompt sections 00–92 to file mapping
    └── prompts/
        └── remove-inline-create-edit-form.md  task prompt: no inline create/edit beside the list
```

## Verification

Run the repository checks that apply to a skill change:

```bash
python -c "
import pathlib, re
root = pathlib.Path('skills/karavi-admin-panel-ui')
text = (root / 'SKILL.md').read_text(encoding='utf-8')
assert re.search(r'(?m)^name:\s*karavi-admin-panel-ui\s*$', text)
assert len(text.splitlines()) <= 500
missing = [p for p in re.findall(r'\]\((references/[^)]+)\)', text)
           if not (root / p).is_file()]
assert not missing, missing
print('PASS', len(text.splitlines()), 'lines')
"
```

Every reference must be reachable from `SKILL.md`; an unreferenced reference or
an unreachable link is a defect.

## License

[Apache-2.0](./LICENSE).
