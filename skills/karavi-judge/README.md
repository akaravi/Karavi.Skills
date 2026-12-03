# karavi-judge

Independent quality and acceptance gate for an implementation, plan, or
integrated delivery. Judge and the seven domains are roles inside the working agent; do not spawn a subagent for them. It judges evidence against the seven-domain criteria and
issues the Judge verdict. A technical blocker becomes an actionable decision.
An advisory disagreement, or a low or medium finding, does not stop the work by itself.

## Coverage

- Karavi as the user entry and orchestrator
- Chain `7expert table → judge-verdict`; both are roles in the working agent
- Scope and acceptance criteria
- Seven independent experts, one domain each, under Judge
- One relevance mask from that fan-in
- Evidence, security, parity, contract, tests, and budget
- A failure scenario for `standard` and `critical`
- Findings with severity, confidence, impact, and verify method
- Separation of warning, degraded, block, and fail
- Recorded disagreement without a silent resolution
- Completion Envelope: Check 1, Check 2, Check 3, and JudgeVerdict
- Final verdict `accept|block|fail`
- Improvements and new scope are routed, not executed

## Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-judge
```

## Use

Use `/karavi-judge` in the agent chat when a plan, code change, migration,
release candidate, or multi-agent result needs an independent review before delivery.

```text
/karavi-judge Review the implementation result and the test evidence for this scope
```

This is a chat command, not a shell command. The packet needs scope,
out-of-scope, profile, acceptance, the Agent Main result, changed files, the
diff, and fresh verification evidence. Include the seven expert outputs and
Customer when activated. Security, parity, contract, and budget evidence are
required only when they apply and a real value exists. Installing the skill
does not create host bots. A missing seat is `missing` or `degraded`.

A command name is not a test result. Provide the artifact paths, acceptance
criteria, `profile=standard`, and open findings.

## Profiles

| Profile | Review |
|---|---|
| `quick` | Internal relevance mask and a one-line summary; a failure scenario only when risk warrants it |
| `standard` | Compact table for relevant domains and at least one failure scenario |
| `critical` | Full seven-domain review, a failure scenario, and every applicable gate |

The seven domains are always in the mask:

1. Management & Business
2. UX/UI
3. Frontend
4. Backend & Architecture
5. Infrastructure & Security
6. Quality & Testing
7. Content & SEO

Only `relevant` domains do deep analysis and supply `verifyMethod`. A
`not-relevant` domain gets one short reason.

### Required roster

Each domain is an independent bot under `judge-verdict`. `judge-verdict` is under `Karavi`.

| Bot | Domain |
|---|---|
| `judge-management-business` | Management & Business |
| `judge-ux-ui` | UX/UI |
| `judge-frontend` | Frontend |
| `judge-backend-architecture` | Backend & Architecture |
| `judge-infrastructure-security` | Infrastructure & Security |
| `judge-quality-testing` | Quality & Testing |
| `judge-content-seo` | Content & SEO |

Only `judge-verdict` may emit `accept|block|fail`. A combined `judge-7expert` bot is not valid.

The user input goes to `Karavi`. Karavi sends one packet to `judge-verdict`.
Judge distributes it, collects `approve|reject|abstain|degraded`, compares the
votes, and returns one verdict to Karavi. A missing or degraded seat is recorded
explicitly.

## Block criteria

- `info|low|medium` findings are recorded and routed. They are not a Block by themselves.
- A Customer or 7Expert disagreement is not a Block unless it makes acceptance, security, contract, parity, or data integrity impossible.
- A demonstrated `high|critical` defect opens a decision so Agent Main can choose remediation, fallback, rollback, or a scope-preserving option. Only a hard safety or authorization stop halts the project.
- Missing evidence blocks only when a required gate cannot be evaluated safely.
- New scope is reported and is not added to the current scope.
- A missing optional seat or tool is `degraded`, not a product failure.
- A technical blocker becomes a decision packet with evidence, options, trade-offs, owner, action, verify method, and residual risk.

## Completion Envelope

```text
Check 1 — scopeComplete
Check 2 — crossSectionComplete
Check 3 — 7ExpertSummary
JudgeVerdict
```

Each section has status, new evidence, and an action. `accept` requires complete
scope and cross-section, passed required gates, and no open blocking finding.
After accept, show at most five valid out-of-scope next actions.

The report is JSON or an evidence-first table with `verdict`, `lifecycle`,
`profile`, `scope`, `relevanceMask`, `rubricStatus`, `findings`,
`failureScenario`, `newEvidence`, `openFindings`, `completionEnvelope`,
`resumeCondition`, and `nextAction`. Lifecycle is not the verdict. Name all
seven handles, their relevance, position, and evidence, and name Karavi as the
upstream owner. For `standard` and `critical`, inspect at least one real
negative path. A missing environment is not a PASS.

Compare the report with [the evidence contract](references/evidence-contract.md)
and [the envelope](references/completion-envelope.md). Recheck only the delta
from the previous verdict. In `judge-plan-loop` the cycle limits are `quick=2`,
`standard=4`, and `critical=6`. Each finding gets at most two fix attempts by
Agent Main. Judge does not fix it.

Source tension: the verdict algorithm in `SKILL.md` requires exactly
`accept|block|fail`, while a technical finding is usually `decision-required`.
Record `decision-required` as a status or action with the decision packet, not
as a fourth verdict. Do not use that tension as permission to stop or to accept without evidence.

## Safety boundary

This skill does not authorize implementation, an automatic fix, commit, push,
merge, Deploy, FTP, secret disclosure, or scope expansion. Judge evaluates the
fan-in. It does not execute the work and does not repeat unchanged tests.

## References

- [`references/relevance-mask.md`](references/relevance-mask.md) — how a domain is selected
- [`references/verdict-rubric.md`](references/verdict-rubric.md) — severity, disagreement, and failure scenario
- [`references/evidence-contract.md`](references/evidence-contract.md) — input, finding, and evidence
- [`references/completion-envelope.md`](references/completion-envelope.md) — Completion Envelope and the final gate
- [`references/resilience.md`](references/resilience.md) — lifecycle, cycle limit, degraded, and resume
- [`SKILL.md`](SKILL.md) — entry point and the Judge contract

## License

Apache-2.0
