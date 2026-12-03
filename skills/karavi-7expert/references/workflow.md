# Workflow

## Skip

Skip this skill for a question, a greeting, or a read-only request. Answer
directly.

## Changing command

1. Read only the domain responsibilities that match the change.
2. Mark every domain `relevant` or `not-relevant` once.
3. Relevant domains complete and correct the instruction. They name the files,
   surfaces, and checks the instruction omitted when those are inside the
   user's scope.
4. They do not add a feature, a migration, or a release step the user did not
   ask for.
5. Pass that completed instruction to judge. Implementation starts only after
   `approve` or `revise-and-approve`.

## Profiles

| Profile | Before judge | After the result |
|---|---|---|
| `quick` | internal mask and a one-line completion | one table, relevant domains only |
| `standard` | short completion from each relevant domain | one table with comment and next step |
| `critical` | completion against every relevant responsibility that the change touches | one table plus the parity inventory when surfaces diverge |

## Disagreement

Record a disagreement between domains. Do not resolve it by expanding scope.
Judge decides whether the instruction may start. After the result, a domain
that still disagrees uses `suggest`, not a second verdict.

## Safety

A suggestion to commit, push, Deploy, expose a secret, or run a destructive
action is still not authorization. The user must request that action explicitly.
