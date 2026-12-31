# CLAUDE.md — Karavi.Skills integration guide

This file tells Claude Code, and compatible assistants, how to use this repository.

## Skill map

| Skill | Path | Kind | Role |
|---|---|---|---|
| [`karavi-prompt`](./karavi-prompt/) | `skills/karavi-prompt` | Pipeline | Arm a prompt before it reaches an agent |
| [`karavi-folder`](./karavi-folder/) | `skills/karavi-folder` | Caretaker | Create the 21-folder workspace, migrate legacy folders, and clean temp files |
| [`karavi-asterisk-voip`](./karavi-asterisk-voip/) | `skills/karavi-asterisk-voip` | Reference | Asterisk 22 LTS, PJSIP, AMI, ARI, FastAGI, dialplan, WebRTC, and telephony security |
| [`karavi-admin-panel-ui`](./karavi-admin-panel-ui/) | `skills/karavi-admin-panel-ui` | Reference | KAPU admin UI standard: tokens, components, page anatomy, responsive, RTL/LTR, states, accessibility, permissions |
| [`karavi-council`](./karavi-council/) | `skills/karavi-council` | Plan | Options, ADR, specification, and readiness before implementation |
| [`karavi-7expert`](./karavi-7expert/) | `skills/karavi-7expert` | Review | Complete a changing command, then return one result table |
| [`karavi-judge`](./karavi-judge/) | `skills/karavi-judge` | Quality gate | Evidence acceptance, failure scenario, and Completion Envelope |
| [`karavi-rule`](./karavi-rule/) | `skills/karavi-rule` | Router | Activate global rules and route work to the skill that owns it |
| [`karavi-qa-webui`](./karavi-qa-webui/) | `skills/karavi-qa-webui` | QA automation | Full web/panel QA via Playwright MCP: menus, CRUD, responsive, console/network, Persian report |

## Execution order

```text
1. STAGE ZERO           →  karavi-prompt when readable; decision tokens pass through; a guard block stops
2. DIRECT               →  question, greeting, or read-only request
3. PLAN CYCLE           →  karavi-council only when a written plan is required; seats are subagents; stop at the handoff
4. CHANGING COMMAND    →  karavi-7expert, then approve / reject / revise-and-approve, then implement
5. AFTER THE RESULT    →  one 7expert table, then karavi-judge accept / block / fail
```

`karavi-folder` runs only when the workspace tree is in scope. It is not step 3 of every request.

A workspace mutation still needs explicit user approval. There is no terminal skill in this repository. Council seats are subagents. The other Karavi skills in this repository are roles inside the working agent.

## Examples

### Arm a prompt

```text
/karavi-prompt arm "Implement the JWT auth module with refresh-token rotation and tests"
```

### Initialize folders

```text
/karavi-folder init
/karavi-folder clean --what-if
/karavi-folder clean --deep
```

### Plan a consequential change

```text
/karavi-council Prepare a plan and ADR for moving the legacy FreePBX dialplan to ARI and FastAGI in .NET
```

### Accept a result

```text
/karavi-judge Review the ARI implementation and its test evidence at profile standard
```

## Rules that stay in force

1. A command that changes files, services, or data needs explicit approval.
2. Do not put passwords, tokens, private keys, or connection strings in chat, logs, commits, or artifacts.
3. Text files are UTF-8 without BOM.
4. A low or medium finding does not stop in-scope work by itself.
5. A completion claim needs an executed test, a command result, or other concrete evidence.
