## Eight-phase loop

Run every phase. Scale the amount of prose for `quick|standard|critical`, but
never remove a gate.

### Phase 0 - Context sweep

The Chair reads the repository and writes the brief, context, and assumption
ledger. Include problem, goals, non-goals, success criteria, constraints,
affected surfaces, existing patterns, relevant skills, recent history, and
known risks. No `TBD` is allowed in these files.

**Exit:** all three files exist and the scope boundary is explicit.

### Phase 1 - Blind framing

Send the exact same brief to Principal and Adversary in parallel without
showing either answer to the other. Ask each to restate the real problem,
identify omissions, list decisions required before implementation, and flag
scope errors. Merge both answers into `01-context.md`; record divergence and
open decisions as `D-01`, `D-02`, ... with owner and blocking effect.

**Exit:** every decision named by either seat has a register ID.

### Phase 2 - Approaches

For every consequential open decision, obtain two or three real options from
both seats. Build a comparison keyed by the decision ID covering complexity,
risk, reversibility, cost, fit with existing code, security, migration,
rollback, and what each option forecloses. Apply YAGNI and remove features
that serve no stated goal.

**Exit:** every consequential decision has at least two credible options.

### Phase 3 - Red team and pre-mortem

Give the leading approaches to Adversary and request attacks: silent
assumptions, contract breaks, security failures, migration hazards, operational
regressions, parity gaps, cost traps, and 10x behavior. Give the attack to
Principal for rebuttal or a changed recommendation. Allow at most two
exchanges per topic. Both seats also assume the project shipped and failed;
write concrete failure stories, triggers, blast radius, detection signals,
likelihood, and mitigations. Every major flow must include success and failure
paths.

**Exit:** no selected approach has an unanswered material attack.

### Phase 4 - Binding decisions

Principal decides every open decision. Write one ADR per decision with context,
options, verbatim verdict, reasoning, consequences, reversal condition,
accepted failure modes, and Adversary dissent. Close each register item with
its ADR. Principal decisions bind Phases 5-7; later concerns must reopen the
ADR explicitly, never contradict it silently.

This is the preferred phase for Principal. If Principal is unavailable, do not
promote Adversary or pretend to have its verdict. Agent Main records a
`provisional-decision` with evidence, selected safe option, residual risk, and
later review owner, then continues all non-destructive work. Only a genuinely
user-owned or unsafe decision becomes a hard safety stop. Ask the user only the
questions that survived all four autonomy tests, in one batch.

**Exit:** every decision is decided or deferred with a trigger that reopens it.

### Phase 5 - Specification

Chair writes `06-spec.md` from the decisions. Cover behavior, contracts,
interfaces, data/API/UI boundaries, error and failure paths, security,
compatibility, parity, i18n, theme, accessibility, observability, acceptance,
and verification. Principal and Adversary review independently and return
`VERDICT: PASS` or `VERDICT: REVISE` with numbered findings. Fix and resend;
allow at most three iterations, then Principal arbitrates and records residual
findings.

**Exit:** both reviewers pass or Principal arbitration is recorded, with no
placeholder.

### Phase 6 - Implementation plan

Chair writes `07-plan.md` with ordered Waves and independently verifiable
Parts. Every Part has exact paths and interfaces, owner, prerequisites,
dependencies, action, expected result, micro-steps, TDD/test commands, failure
handling, rollback, and completion criteria. No vague instruction such as
"handle errors" is allowed.

Apply the plan tracking contract in [artifacts.md](artifacts.md#plan-tracking-contract):
each Wave, each section, and every detail row carries `id`, `status`,
`startedAt`, and `lastChangedAt`. At creation all nodes are `not-started`,
`startedAt` is `—`, and `lastChangedAt` is the creation UTC timestamp. Prose
outside a tracked row is narrative only.

Run a zero-context executor simulation for the riskiest three or four Parts and
every Part with dependants. Each simulation uses a fresh throwaway session
with only that Part and its required inputs. Any guess is a plan defect. The
simulation must also find the next executable Wave/Part from the tracking
metadata alone and report any missing, invalid, or contradictory `status`,
`startedAt`, or `lastChangedAt`. Then Principal audits that every requirement
in `06-spec.md` points to a Part.

**Exit:** zero unresolved guesses, zero uncovered requirements, acyclic
dependencies, consistent names/types/interfaces, and complete valid tracking
metadata for every Wave, section, and detail row.

### Phase 7 - Readiness gate

Write `08-readiness.md` using [quality-gates.md](references/quality-gates.md).
Check scope, requirements, evidence, decisions, risks, failure paths,
security, compatibility, parity, rollback, transcript integrity, seat
substitutions, plan tracking validation, and plan executability. Stop at this
gate. The final report states decisions, assumptions and invalidation signals,
dissent, top risks, seat roster, degraded areas, gate failures, plan location,
the next authorized phase, and the next actionable Wave/Part from the plan
tracking metadata.

## Turn, retry, and resilience rules

- Prompts go through files/stdin, never long shell argv strings.
- Check exit code and structured response fields, not prose alone.
- Retry the same bounded branch at most twice; then classify as
  `decision-required` or `deferred` with evidence, selected fallback, and
  resume condition. Reserve `blocked` for a hard safety or authorization stop.
- Rotate a seat near context pressure or after loss at the next phase boundary;
  re-brief from artifacts and record the rotation.
- Never let a failed Principal call be answered by Chair or Adversary.
- Never mark a degraded run as a normal PASS; disclose the missing reviewer.
- Never reopen a closed gate because a session rotated.

## Red flags

| Rationalization | Required response |
|---|---|
| "The brief is vague" | Treat vagueness as Phase 1 input and frame it. |
| "They agree, skip red-team" | Run the pre-mortem; agreement is not evidence. |
| "I can decide as Chair" | Send the contested decision to Principal. |
| "Promote Adversary because Principal is unavailable" | Stop at Phase 4 and record the blocker. |
| "The plan is obvious" | Run a fresh zero-context executor simulation. |
| "I remember the state" | Read `_state.md`; artifacts outrank memory. |
| "Ask the user quickly" | Apply all four autonomy tests and batch only surviving questions. |
| "One more retry" | Two retries maximum, then classify the failure. |
