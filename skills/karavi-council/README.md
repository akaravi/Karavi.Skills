# karavi-council

Planning-first skill. It turns an unclear, sensitive, or multi-part request
into a documented technical decision and an executable plan before implementation.
It uses repository evidence, official documentation, option analysis, a red team,
an ADR, and a readiness check, then stops at readiness.

## Coverage

- Place in the chain `stage zero → Council subagents → readiness handoff`; implementation is a later changing command
- Context sweep, brief, context, and assumption ledger
- Chair / Agent Main, Principal, Adversary, and Customer
- Independent problem framing and scope / out-of-scope
- Real options with trade-offs, cost, security, migration, and rollback
- Red team, pre-mortem, and residual risk
- Binding architecture decisions and an ADR with evidence and an invalidation condition
- Specification covering contract, failure path, i18n, theme, and acceptance
- Wave-ordered multi-part plan with dependency, owner, file, command, test, and micro-step
- Plan tracking on every Wave, section, and detail row: `id`, `status`, `startedAt`, and `lastChangedAt` (UTC ISO-8601) so later agents can select the next action and detect stale or blocked work
- Fresh-context executor simulation for high-risk parts
- Readiness gate and handoff of the plan without running the implementation

## Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-council
```

The host agent must be able to read the repository, write planning artifacts,
and spawn one subagent per seat. The Chair stays in the working agent.
Read the host adapter, CLI contract, and resilience notes before calling seats.
Record the real tool and authentication limits. This skill is not required for
a small, reversible change with a clear verification path.

## Use

Use `/karavi-council` when a technical decision, architecture, migration,
several consumers, a security risk, or more than one implementation path needs
a documented plan before coding.

This skill produces the plan and the readiness result. After implementation and
evidence collection, acceptance goes to `karavi-judge`. Council does not emit
`accept|block|fail`.

```text
/karavi-council Prepare a plan for the API contract change and the consumer migration
```

## Output layout

```text
karavi/karavi.plans.prompt/<YYYY-MM-DD>-<slug>/
├── _transcript/    auditable prompt and reply for each seat
└── _work/          intermediate output; keep it gitignored
```

Each Part needs scope, prerequisite, dependency, owner, exact files, action,
expected result, verify method, rollback, and completion criteria. Parts are
grouped into ordered Waves. Every Wave, every section, and every detail row
carries `id`, a status from `not-started|in-progress|blocked|done|skipped|failed`,
`startedAt`, and `lastChangedAt`; see the plan tracking contract in
[references/artifacts.md](references/artifacts.md#plan-tracking-contract).

## Decisions and Block

- Agent Main drives in-scope technical decisions from evidence. A disputed decision belongs to the Principal. The Adversary is advisory. Only the Chair writes artifacts.
- Advisory disagreement, `info|low|medium` findings, and in-scope improvements are recorded and routed. They do not stop the workflow by themselves.
- New scope is reported separately and is not executed without a new instruction.
- A demonstrated `high|critical` defect, or a missing required prerequisite, becomes a decision packet with options, owner, action, verification, and residual risk. The active state is `decision-required`. Stop only for a hard safety or authorization issue.
- A missing seat is `degraded`. Do not invent its result.
- Ask the user only when the decision is blocking, cannot be inferred, neither technical path can resolve it, and the cost of a wrong choice is material.

## Safety boundary

This skill does not authorize implementation, commit, push, merge, Deploy, FTP,
a production change, secret access, or scope expansion. At readiness it hands
off the plan and the real blockers. Code execution is a separate step.

## Readiness

Run all eight stages, 0 through 7. `quick|standard|critical` changes the depth,
not which gates exist. Match the artifacts to [the readiness checklist](references/quality-gates.md):
every requirement reaches the specification and a Part, dependencies are
acyclic, decisions and dissent are recorded, every Wave and detail carries
valid status and dates, and a fresh simulation of a high-risk Part has no
unresolved guess and can identify the next actionable Wave/Part. That evidence
shows the plan is ready.
It is not a claim that implementation tests passed.

On resume, read `_state.md` and the transcripts first. Session memory does not
replace an artifact. The final report shows the real roster, degraded limits,
risk, the plan path, and the next allowed step. `SKILL.md` allows a
`provisional-decision` and non-destructive continuation when Principal is
absent in Phase 4, while the Red flags table calls that a stop in Phase 4.
Report that source conflict. Do not invent a Principal vote or present the run as a normal PASS.

## References

- [`references/artifacts.md`](references/artifacts.md) — state, artifact, and Part contract
- [`references/prompts-and-resilience.md`](references/prompts-and-resilience.md) — seat prompts and degraded behavior
- [`references/cli-invocation.md`](references/cli-invocation.md) — read-only execution and seat sessions
- [`references/host-adapters.md`](references/host-adapters.md) — host capability contract
- [`references/quality-gates.md`](references/quality-gates.md) — readiness gate and handoff checklist
- [`references/resilience.md`](references/resilience.md) — timeout, rotation, quorum, pause, and resume
- [`SKILL.md`](SKILL.md) — entry point and decision rules

## License

Apache-2.0
