# Parity inventory

Use this only when a change touches more than one surface, locale, or consumer.
Quick work keeps the inventory internal and one line. Standard, critical, or
any real parity risk uses the table.

```text
| surface | artifact | locale | consumer | owner | requiredChange | status | evidence |
|---|---|---|---|---|---|---|---|
```

Record only surfaces the change actually affects, plus the sibling, locale, or
consumer that must stay aligned with them. Do not add a hypothetical consumer.

Unresolved parity is a blocker for the result review. The affected domain
returns `suggest` with the missing surface as the next step, unless the active
rule already says that gap blocks delivery. This inventory does not replace
that rule.
