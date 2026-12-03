# karavi-7expert

Seven-domain role inside the working agent. Do not spawn a subagent for a domain. It completes a changing command before
Judge, then returns one result table. Questions, greetings, and read-only
requests skip this skill.

This skill does not implement the work and does not issue the Judge verdict.
`karavi-judge` owns the separate evidence gate.

## Domains

1. Management & Business
2. UX/UI
3. Frontend
4. Backend & Architecture
5. Infrastructure & Security
6. Quality & Testing
7. Content & SEO

Only a `relevant` domain completes the instruction or appears in the result table.

## Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-7expert
```

## Use

```text
/karavi-7expert Complete this changing command before implementation
```

Before implementation, the output is the completed instruction. After the result,
the output is this table:

```text
# | domain | verdict | comment | next step
```

`verdict` is only `approve` or `suggest`. A `suggest` row is not executed until
the user selects it. It does not authorize commit, push, Deploy, or a destructive action.

## References

- [`SKILL.md`](SKILL.md) — entry and role boundary
- [`references/domains.md`](references/domains.md) — responsibility of each domain
- [`references/workflow.md`](references/workflow.md) — before and after Judge
- [`references/result-table.md`](references/result-table.md) — table contract
- [`references/parity.md`](references/parity.md) — inventory of surfaces that are actually affected

## License

Apache-2.0
