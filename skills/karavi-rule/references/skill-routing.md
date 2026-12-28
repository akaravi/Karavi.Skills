# v3 to v4 skill-routing map

v4 keeps rules that are global invariants and delegates workflow procedures to
the personal skills below. Delegation is a required route, not duplicated text.

| v3 capability | v4 owner | Route condition |
|---|---|---|
| folder initialization, migration, cleanup, and temporary-file boundaries | `karavi-folder` | the request changes workspace structure or removes temporary data, and `SKILL.md` is readable |
| domain completion before judge, and the single result table | `karavi-7expert` | the request changes something, and `SKILL.md` is readable |
| plan-writing cycle: council seats as subagents, readiness with valid `07-plan.md` tracking metadata, and return on a recorded gap | `karavi-council` | the request needs a written plan or plan-tracking contract, and `SKILL.md` is readable; a missing skill does not invent the cycle or a seat |
| pre-implementation gate plus evidence acceptance of the result, including plan tracking validation for plan artifacts | `karavi-judge` | a changing command, plan, or delivery claim, and `SKILL.md` is readable |
| stage zero: correct the incoming instruction, bind plan tracking for Wave plan prompts, show the text and guard verdict, then enter the flow | `karavi-prompt` | every instruction except a greeting, approval, rejection, deletion decision, or one selected suggestion, and `SKILL.md` is readable; a missing skill sends the raw text on |
| language, scope, secrets, authorization, Git, Deploy/FTP, encoding, API, security, i18n, accessibility, and observability invariants | `karavi-rule` plus v4 source | always active when the rule applies |
| product version ownership and `update ver` (`global-version-abcd`) | `karavi-rule` plus v4 source | a version is bumped, set, or reviewed; load `references/version-update.md` |
| admin UI standard: design tokens and themes, component library, page anatomy, responsive and RTL/LTR behavior, search and filters, forms and details, tables and trees, states, schema-driven UI, permission-aware screens, WCAG 2.2 AA, fa/en parity, traceability and DoD | `karavi-admin-panel-ui` | an in-scope admin UI surface is designed, implemented, or reviewed, and `SKILL.md` is readable; it is a reference role, supplies evidence, and never emits the judge verdict |

The coordinator reads only the selected skill's entrypoint and the references
needed for the current mode. It records `skillsInvoked` with name, role, and
evidence once. Missing optional tooling is degraded, not fabricated. Technical
disagreement becomes a decision packet with evidence, options, trade-offs,
selected option, owner, action, verification, and residual risk.

System order: stage zero, then a direct answer, a council plan cycle, or a changing command. A council plan ends at readiness with valid `07-plan.md` tracking metadata; executing or updating that plan is a changing command. A changing command is 7expert, then the pre-implementation verdict, then implementation, then the 7expert table, then evidence acceptance. Folder, telephony, and deploy skills are not global steps.

`karavi-council`, `karavi-folder`, and `karavi-judge` are mandatory installs.
`karavi-7expert` is installed with them and used when readable. `karavi-prompt`
is used when readable. Not every workflow runs every skill. This preserves
cost control and prevents a planning-only request from being treated as an
implementation acceptance.
