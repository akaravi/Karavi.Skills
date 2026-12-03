# Host adapters

This document maps `karavi-council` onto the host that is actually available.

## 1. Host capability matrix

| Host | Background agents | Interactive terminal / PTY | Browser | State persistence |
|---|---|---|---|---|
| omp / OpenCode | Yes, through `task` and `workpool` | Yes, through `bash` and `pty` | Yes, through the Chromium driver and helpers | `local://` artifacts and system URLs |
| Claude Code | Yes, parallel tasks | No, standard shell only | Needs an external tool | Disk files and session logs |
| Cursor / Cline | Yes, through the host subagent tool | Yes, the IDE terminal | No | Editor state and local storage |

## 2. Fallback

If a capability is missing, continue in a recorded degraded mode:

1. No subagent tool: record the seat `degraded`. Do not play that seat inside the Chair.
2. No browser: use compiler logs, command-line tests, and static reports.
3. No PTY: run commands in a plain shell with a bounded timeout.

## 3. Examples

### omp, with a subagent

```text
# The chair writes the brief, then asks for a security review when a task tool exists:
context: "Review security risks in the authentication module"
task: "Review security headers and secret-leak paths in auth.ts"
solutionSpace: "Review the applicable OWASP patterns"
```

### Cursor, one subagent per seat

The Chair writes the brief, then spawns Principal and Adversary as separate
subagents with the same brief. A labeled block inside the Chair's own reply is
not a seat result. The Chair writes the ADR only after those subagent replies
are on disk.
