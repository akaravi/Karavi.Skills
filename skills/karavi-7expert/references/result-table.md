# Result table

After the result, show exactly one markdown table. Do not add a second summary
table for the same review.

```text
| # | domain | verdict | comment | next step |
|---|---|---|---|---|
| 1 | Backend & Architecture | approve | Envelope matches the touched route. | |
| 2 | Quality & Testing | suggest | Contract test does not cover the empty list. | Add that case when the user selects it. |
```

Rules:

- `#` is the canonical domain number, from 1 to 7.
- `verdict` is only `approve` or `suggest`.
- `comment` states the evidence, not a restatement of the whole change.
- `next step` is empty when the verdict is `approve`.
- Omit every domain marked `not-relevant`.
- Do not execute a `suggest` row in the same turn.
- If the user selects a row, that row becomes the next changing command and
  re-enters the workflow from the start.
- Do not put secrets, credentials, or raw logs in the table.
