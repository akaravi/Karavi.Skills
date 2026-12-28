# karavi-prompt

Prompt-arming pipeline for coding agents. A prompt that a user wants to send
to an agent is engineered first, shown in one in-execution panel, and only then
dispatched in its armed form.

## Why this skill exists

Sending raw text to an agent drops three controls: the output shape, the trust
boundary, and the completion criterion. `karavi-prompt` turns those into one
inspectable contract and shows a panel before every run.

## Pipeline

| Stage | Work |
|---|---|
| `INTAKE` | Intent contract: goal, scope, outOfScope, constraints, acceptance, verifyMethod, target, untrusted |
| `ENGINEER` | Armed prompt: layer order, tags, operational definitions, grounding, output shape, token budget |
| `GUARD` | Scan for secrets, injection, taint, contract gaps (including plan tracking), placeholders, arm-delta, budget, portability, and mode |
| `PANEL` | One panel with run, target, verdict, size, digest, and the armed prompt |
| `DISPATCH` | Send that same armed text to exactly one target |
| `LEDGER` | Record digest, verdict, and outcome in `karavi-prompt.jsonl` |

## In-execution panel

On a host without a shell, the same information is rendered as markdown or JSON.
The panel is the contract. The script is a convenience, not the only guard implementation.

## Hard rules

1. A raw prompt is never dispatched.
2. The panel is mandatory before dispatch.
3. The guard is fail-closed: any `block` finding stops the run.
4. A secret never enters the panel, the ledger, or the dispatch. It becomes `[REDACTED]`.
5. Untrusted data stays inside a labeled data-only tag.
6. Dispatch is exactly the armed text, not a summary and not a rewrite.
7. The panel states the mode. The panel does not replace explicit user approval for a mutation.
8. Every run writes one ledger line. An unclosed run does not help the eval set.
9. A plan prompt binds the plan tracking contract: every Wave, section, and
   detail row carries `id`, `status`, `startedAt`, and `lastChangedAt`; a plan
   with missing, invalid, or contradictory tracking fails acceptance.

## Auto mode

| Chat command | Effect | Script |
|---|---|---|
| `/karavi-prompt auto on` | Arm prompts bound for subagents | `karavi-prompt.auto.ps1 -On` |
| `/karavi-prompt auto off` | Return to manual arming | `karavi-prompt.auto.ps1 -Off` |
| `/karavi-prompt auto status` | Show state and targets | `karavi-prompt.auto.ps1 -Status` |

While auto mode is on, the main agent runs `INTAKE → ENGINEER → GUARD → PANEL`
before a subagent dispatch. The helper only stores and shows state. It does not
install a host-wide hook. Auto mode does not authorize mutation, network access, or a guard bypass.

## Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-prompt
```

## Use

The helpers need PowerShell and read access to the skill files. Samples assume
the skill is installed at `.agents/skills/karavi-prompt/` from the repository
root. Replace that with the real path. Without a shell, the agent applies the
guard and renders the markdown panel from
[the panel contract](references/panel-and-dispatch.md). This skill does not
replace ordinary code editing or the `karavi-judge` acceptance verdict.

Before `arm`, build the spec from [the real schema](references/arming-pipeline.md#spec-schema):
`rawPrompt`, `armedPrompt`, `intent` with goal, scope, outOfScope, constraints,
acceptance, verifyMethod, and untrusted, plus a top-level `target` with host,
agent, model, and mode. The helper does not engineer the raw text. The agent
must supply the full `armedPrompt`. The spec must not contain a secret.

```powershell
# 1. Write the spec. The pattern is in references/templates.md
# 2. Arm it: guard, panel, ledger, and dispatch text
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.arm.ps1 -Spec .\spec.json

# Replace kp-run-id with the RUN id printed above

# Run the guard again on a saved run
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.guard.ps1 -Run kp-run-id

# Redraw only the panel
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.panel.ps1 -Run kp-run-id

# Preview removal of old runs. karavi-folder clean does not see runs/
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.ledger.ps1 -Purge -WhatIf

# ASCII panel for a host that cannot render UTF-8 box drawing
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.panel.ps1 -Run kp-run-id -Ascii

# Turn automatic arming on or off
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.auto.ps1 -On
& .\.agents\skills\karavi-prompt\scripts\karavi-prompt.auto.ps1 -Off
```

`arm.ps1` prints the panel, then `RUN`, `VERDICT`, `ENVELOPE`, `PROMPT`, and
after `---DISPATCH---` the armed text. On `block` it prints findings and does
not draw a panel.

The helper prints the dispatch text. The host calls the target agent. The panel
example is illustrative, not a test result. On `pass` or `warn`, show the panel
first and then send that same text to one target. A changed text or target
needs a new arm, digest, and panel.

Artifacts, the raw text, the armed text, and the panel go under
`karavi/karavi.temp.status/karavi-prompt/runs/`. The ledger is
`karavi/karavi.temp.status/karavi-prompt/karavi-prompt.jsonl`. After the target
replies, close the run with the real outcome. Use a score only after a real
evaluation. `-Purge -WhatIf` is a preview. A real delete needs permission and
does not clear the ledger.

## Exit codes

| Code | Meaning |
|---|---|
| `0` | `pass` — panel drawn; dispatch is allowed |
| `1` | `block` — secret, injection, or mode; nothing was dispatched |
| `2` | `warn` — panel drawn with findings; dispatch is allowed |
| `3` | Input error — incomplete spec, unreadable file, or invalid JSON |

## References

The `references/` set covers seven-layer architecture, XML structure, the
optimization playbook, anti-patterns, constraints, the trust and injection
model, grounding, tool and agent prompts, chain of thought, and the
eight-dimension evaluation rubric.

| File | Topic |
|---|---|
| [arming-pipeline.md](references/arming-pipeline.md) | Stage contract, spec and envelope schema, state machine |
| [panel-and-dispatch.md](references/panel-and-dispatch.md) | Panel specification, markdown form, host adapters, dispatch |
| [prompt-architecture.md](references/prompt-architecture.md) | Seven layers, XML versus markdown, order |
| [optimization-playbook.md](references/optimization-playbook.md) | Model class, technique catalog, token budget, compression |
| [anti-patterns.md](references/anti-patterns.md) | Defect catalog and the correction |
| [constraints-and-guardrails.md](references/constraints-and-guardrails.md) | Constraint range, meta-rule, guardrail, test |
| [security-and-injection.md](references/security-and-injection.md) | Taint model, defense layers, red team |
| [grounding-and-context.md](references/grounding-and-context.md) | Quote-then-answer, long context, project map |
| [agent-and-tool-prompts.md](references/agent-and-tool-prompts.md) | Tools, multi-turn durability, handoff |
| [reasoning-and-chaining.md](references/reasoning-and-chaining.md) | Chain-of-thought level, chaining, cross-step validation |
| [evaluation-and-scoring.md](references/evaluation-and-scoring.md) | Eight-dimension rubric, eval set, A/B, regression |
| [templates.md](references/templates.md) | Armed-prompt skeleton for each class |

## Layout

```text
karavi-prompt/
├── SKILL.md       entry, decisions, and contract
├── README.md      user documentation
├── references/    on-demand, one file per topic
├── scripts/       PowerShell helpers
└── tests/         Pester tests
```

## Verification

These checks are for a local install. They are not a claim that a run succeeded.
A run is acceptable only with a complete intent, labeled untrusted data, a guard
without `block`, a panel before dispatch, identical dispatch text, and a
recorded outcome. The guard is pattern detection, not a guarantee that every
secret or injection is found.

## Related

- [`karavi-rule`](../karavi-rule/) — rule layer and routing
- [`karavi-council`](../karavi-council/) — architecture decision and specification
- [`karavi-judge`](../karavi-judge/) — final evidence verdict
- [`karavi-7expert`](../karavi-7expert/) — completes a changing command before Judge
- [`karavi-folder`](../karavi-folder/) — `karavi/` structure; `clean` does not see `karavi-prompt/runs/`, so use `-Purge` in this skill

## License

Apache-2.0
