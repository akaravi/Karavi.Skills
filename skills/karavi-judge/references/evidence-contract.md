# Judge Evidence Contract

## Input envelope

```text
scope | outOfScope | profile | acceptanceCriteria | agentMainResult
changedFiles | diffEvidence | tests | verification | securityEvidence
parityEvidence | contractEvidence | sevenExpertOutput | customerOutput
openFindings | priorVerdict | cycleNumber
```

Fields are required when relevant to the scope. An omitted required field is a
finding. A field is not evidence until it has a source, timestamp or changed
status, and an observable result.

## Finding schema

```text
id | severity | message | path | line | confidence | impact | evidence
owner | verifyMethod | resumeCondition
```

Severity is `info|low|medium|high|critical`; confidence and impact are `H|M|L`.
`resumeCondition` is mandatory for a blocking finding. Findings must be
deduplicated by root cause; keep separate evidence only when status changed.

## Plan artifact evidence

When the reviewed scope includes an implementation plan or a Wave plan update
(`07-plan.md`), its tracking metadata is part of the required evidence. Every
Wave, section, and detail row must carry
`id`, a `status` from `not-started|in-progress|blocked|done|skipped|failed`,
`startedAt`, and `lastChangedAt` in UTC ISO-8601. `startedAt` is `—` only
before work starts and is never later than `lastChangedAt`; `in-progress`,
`done`, and `failed` rows set `startedAt`; every Wave and section agrees with
its children's derived status and `lastChangedAt`, and a container `startedAt`
is set once on first descendant start and never changed. Missing, invalid,
backdated, future-dated, or contradictory tracking is a finding. A plan whose
tracking does not identify the next actionable Wave/Part and its dependencies
cannot be accepted as executable.

## Evidence quality

- Fresh: produced for the current scope or explicitly unchanged and still valid.
- Specific: points to a path, command, test, response, or artifact.
- Reproducible: another reviewer can repeat the verification.
- Sufficient: covers the acceptance claim and its relevant failure path.
- Safe: contains no secret, credential, PII, or raw sensitive log.

Do not substitute a plan for execution evidence, a command name for a result,
or a green health check for functional acceptance.
