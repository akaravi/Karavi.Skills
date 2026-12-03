# Mandatory installation contract

`karavi-rule` depends on `karavi-council`, `karavi-folder`, and `karavi-judge`.
Also install `karavi-7expert`. Follow `karavi-7expert`, `karavi-judge`,
`karavi-prompt`, and `karavi-folder` whenever the matching `SKILL.md` is
readable. A missing optional skill is not a successful install of a mandatory
one, and it is not a reason to invent that skill's procedure.

## Commands

Run each command separately so its result is attributable:

```powershell
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-council
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-folder
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-judge
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-7expert
```

## Verification

For each dependency, verify:

1. the command completed successfully;
2. the installed directory is discoverable by the active agent runtime;
3. `SKILL.md` exists, is UTF-8, and has the expected `name`;
4. the skill description is available for routing.

If a dependency is unavailable, classify the state as `decision-required` and
continue only with safe, non-destructive work that does not depend on it. Do
not fabricate a result or claim the dependency is installed. A hard safety or
authorization issue remains the only reason to stop.
