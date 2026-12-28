---
name: karavi-rule
description: Use when activating or applying Karavi's global rules, installing the required Karavi workflow skills, routing work to the correct skill, or updating the canonical rule source.
---

# Karavi Rule

When responding conversationally under this Skill, address the user as
`رفیق جونم`. Do not use the previous personal form of address.

## Purpose

This skill is the complete global-rule layer for Karavi work. It activates the
canonical `assembledPrompt.v*.txt` rule source, preserves the complete rule
corpus as a loadable reference, and makes the three core personal skills
available before work begins. It keeps global invariants visible while
delegating workflow-specific behavior to the skill that owns it. This skill is a role inside the working agent and does not spawn a subagent.

The canonical source is bundled inside this skill and is never fetched from
outside the repository:

```text
references/canonical/assembledPrompt.v4.0.2.txt
```

If that bundled source is not present, treat the installation as incomplete;
do not silently invent or substitute a rule source.

## Init command

`/karavi-rule init` installs this skill's own bundled rule into the global
instruction surface of every supported Agent, so the rule is permanently
invoked on all requests. The initializer is self-contained: it reads the
bundled `references/canonical/assembledPrompt.v4.0.2.txt`, extracts the
requested locale, resolves the shared subagent schema, writes each Agent's
global file, and verifies every destination by hash, exact body, encoding, and
legacy sidecar removal.

From a PowerShell session, the equivalent command is:

```powershell
& .\scripts\karavi-rule.init.ps1 -Language en
```

The bundled source is English only. `-WhatIf` previews the destinations without
writing. The initializer creates backups by default; `-NoBackup` is allowed only
when the caller explicitly accepts that loss of the previous generated copy.
Never edit the generated destination files directly.

## Mandatory skill installation

On activation, issue and verify the installation commands. `karavi-council`,
`karavi-folder`, and `karavi-judge` are mandatory. `karavi-7expert` is installed
with them and is mandatory to follow only when its `SKILL.md` is readable. Do
not proceed as if this skill were complete when a mandatory command fails or
that skill is not discoverable.

```powershell
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-council
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-folder
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-judge
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-7expert
```

After installation, verify that each skill has a readable `SKILL.md` and that
the loaded skill name matches exactly. `karavi-admin-panel-ui` is a reference role and is
not a mandatory install; when it is absent, record `degraded` for the UI surface
and continue, never fabricate its procedure or a KAPU verdict. Installation does not authorize commit,
push, Deploy, FTP, production changes, secret access, or scope expansion.

## Routing contract

| Situation | Required skill | Required behavior |
|---|---|---|
| workspace tree, `karavi/` migration, cleanup, or temporary-file removal | `karavi-folder` | when its `SKILL.md` is readable, load and follow its safety and path-boundary rules |
| a changing command, including executing or updating a Wave plan, before judge and again on the result | `karavi-7expert` | when its `SKILL.md` is readable, relevant domains complete the instruction (including plan tracking requirements for a Wave plan), then show one result table |
| plan writing for consequential, multi-part, or unclear work, including `07-plan.md` tracking metadata and readiness | `karavi-council` | when its `SKILL.md` is readable, run its seats as subagents and cycle until readiness with valid tracking metadata; a recorded gap returns to council and does not start implementation |
| pre-implementation gate and evidence acceptance of the result, including plan tracking validation | `karavi-judge` | when its `SKILL.md` is readable, use it for evidence acceptance; the pre-implementation verdict stays `approve`, `reject`, or `revise-and-approve` |
| an incoming instruction, before the work flow, including a prompt that creates, updates, reviews, or executes a Wave plan | `karavi-prompt` | when its `SKILL.md` is readable, correct it, bind the plan tracking contract for a plan prompt, show the corrected text and the guard verdict, then enter the flow with that text; a guard block stops the flow |
| an admin UI surface: tokens, components, page anatomy, responsive, RTL/LTR, search, forms, tables, trees, states, accessibility, permission-aware screens | `karavi-admin-panel-ui` | when its `SKILL.md` is readable, load only the reference for that surface, cite the KAPU IDs with classification and traceability status, and never emit an acceptance verdict |

Use the minimum relevant skill set. The system order is:

1. Stage zero runs first when `karavi-prompt` is readable, except for a greeting, an approval, a rejection, a deletion decision, or selection of one result-table suggestion. A guard block stops the flow.
2. A question, greeting, or read-only request is answered directly.
3. Consequential, multi-part, or unclear work enters `karavi-council` when that `SKILL.md` is readable. Its seats are subagents. Readiness loops until the handoff and requires valid `07-plan.md` tracking metadata. Implementation does not start inside that cycle.
4. A changing command, including implementation after a ready handoff or a Wave plan update/execution, is completed by `karavi-7expert` inside the working agent, then the pre-implementation verdict is `approve`, `reject`, or `revise-and-approve`.
5. After the result, `karavi-7expert` shows one table. `karavi-judge` then accepts the evidence with `accept`, `block`, or `fail` (validating plan tracking metadata when the scope includes `07-plan.md`) and does not replace the three pre-implementation verdicts.
6. `karavi-folder`, `karavi-asterisk-voip`, `karavi-admin-panel-ui`, and either deploy skill run only when their own trigger matches, as roles inside the working agent. `karavi-admin-panel-ui` is the KAPU procedure owner for an in-scope admin surface: seats 2 and 3 of `karavi-7expert` apply it, `karavi-prompt` carries its constraints and acceptance into an armed UI prompt, and it supplies evidence to `karavi-judge` without voting.

The Coordinator/Agent Main remains responsible for scope, synthesis, execution,
verification, and decision routing.

## Global rule boundaries

The active v4 source retains language matching, scope and authorization,
secrets, Git, Deploy/FTP, encoding, API/security, i18n,
observability, and other always-on invariants. The stored English rule text is
available in [global-rules-complete.md](references/global-rules-complete.md) and its
coverage/ownership contract is in [coverage-matrix.md](references/coverage-matrix.md).
Do not read the complete corpus. Open only the rule heading that the coverage
matrix marks for the current trigger. An identifier explicitly
merged in this revision is gone, and the surviving identifier owns that
invariant. Do not infer that a rule is gone merely because v4 delegates its
workflow to another skill.

The product-version invariant (`global-version-abcd`) has its implementable
procedure in [references/version-update.md](references/version-update.md):
one committed version parameter per project, derived artifacts, and a drop-in
`update ver` template at [assets/update-ver.template.ps1](assets/update-ver.template.ps1).

Operational overlap is intentionally removed from v4 and replaced by the
routing contract above. `karavi-council`, `karavi-folder`, `karavi-judge`,
`karavi-7expert`, and `karavi-prompt` are the executable owners of their
procedures when each `SKILL.md` is readable; `karavi-rule` remains the
policy owner and verifies that the delegated skill was loaded. Do not copy a
delegated procedure into a generated Global Rule destination.

Technical disagreement or a finding is first an evidence-backed
`decision-required` record, not an automatic project stop. Select and execute
the safest in-scope option when possible. Reserve `blocked` for a hard safety
or authorization stop, and record the exact resume condition.

## Efficiency

Keep role ownership and the gates. Do not load a skill reference, the rule
corpus, or a transcript unless the current step names it. The longer budget is
in [efficiency.md](references/efficiency.md); open it only when a run is over
budget.

## Verification record

Before reporting activation, record only changed evidence:

- canonical source path and active source identity;
- the installation commands and their exit status;
- discovered skill paths and readable entrypoints;
- selected routing decision and any `decision-required` item;
- the next action and its verification method.

Read only the linked references needed for the current mode:

- [installation.md](references/installation.md) for installation and checks;
- [karavi-rule.init.ps1](scripts/karavi-rule.init.ps1) for global initialization;
- [skill-routing.md](references/skill-routing.md) for the delegation map;
- [coverage-matrix.md](references/coverage-matrix.md) to find the one rule heading that matches this trigger;
- [global-rules-complete.md](references/global-rules-complete.md) only for that heading, never the whole file;
- [migration.md](references/migration.md) for canonical source maintenance;
- [efficiency.md](references/efficiency.md) only when a run is over budget.
