# karavi-asterisk-voip

Version-aware reference for building, connecting, testing, and troubleshooting
Asterisk and VoIP systems.

- Canonical reference version: `Asterisk 22 LTS`
- Compatibility and upgrade: separate guides for Asterisk 16, 20, 23, and 24. A guide does not prove that every module or library works on every version.

This skill is a domain guide for developers and telephony engineers. It is not
an installable PBX and not a client library. Application contracts,
authorization, and persistence stay in the application. Asterisk settings do
not replace them. The full routing rules are in [SKILL.md](SKILL.md).

## 1. Layout

```text
skills/karavi-asterisk-voip/
├── SKILL.md              entry, checklists, and decision rules
├── README.md             commands and worked examples
└── references/           domain references:
    ├── pjsip-sip.md                      PJSIP, trunks, and endpoints
    ├── ari.md / ari-dotnet-*.md          REST and WebSocket call control
    ├── ami.md / ami-dotnet-*.md          AMI events and live call monitoring
    ├── agi-fastagi.md                    script processing and a .NET FastAGI server
    ├── dialplan-ivr.md                   queues, IVR, and call routing
    ├── sip-wss-webrtc-webphone.md        browser phones over WebRTC/WSS
    ├── media-webrtc-advanced.md          codecs, SRTP, and media tuning
    ├── security-hardening.md             ports, Fail2ban, and firewall
    ├── testing-sipp-load-faults.md       SIPp load and fault simulation
    └── troubleshooting-runbooks.md       step-by-step diagnosis
```

## 2. Before live work

Reading the skill needs an agent that can read files. Before implementation or
a live connection, take these from the real project and environment:

- Exact Asterisk or FreePBX version, operating system, topology, channel driver (`PJSIP` or `chan_sip`), and loaded modules.
- Transport, codec policy, SIP/RTP and NAT path, a lab endpoint or trunk, and a least-privilege account.
- Language, runtime version, and the project's adapter library. .NET, Python, Node.js, SIPp, or the Test Suite are required only for the scenario that uses them.
- Environment scope, permission for the operation, the application's error and data contract, recording and PII policy, and rollback.

Use the skill to design, implement, review, or diagnose AMI, ARI, AGI, dialplan, queues, and media. Do not use it as a general OS installer, a password manager, or an automatic production change.

### Scenario 1: design a PJSIP trunk

```text
Using karavi-asterisk-voip, review this project's PJSIP settings.
First identify version, transport, NAT, and codec policy from the available evidence.
Propose only the endpoint, AOR, auth, and registration design and the tests it needs.
Do not edit a server file, reload, register, or place a real call.
```

Start with [base PJSIP](references/pjsip-sip.md), [trunk and failover](references/pjsip-advanced.md), and [the configuration model](references/configuration-model.md). Provider values and secrets come from the authorized configuration. Writing `password=ENV_TELCO_SECRET` does not by itself enable environment expansion. Do not hand-edit generated FreePBX files.

### Scenario 2: FastAGI in .NET

Use [the FastAGI hosted service](references/fastagi-dotnet-hosted-service.md) and [the AGI contract](references/agi-fastagi.md) for hosting, framing, and shutdown. The [command loop](references/code-examples.md) is an adapter pattern, not a production application. Reading the environment until a blank line, interpreting each command result, cancellation and hangup, deadline, and disposal must be tested in the project. Do not write Caller ID to a raw log, and do not expose the listener without an ACL.

### Scenario 3: ARI, WebSocket, and Stasis

```text
For the current project adapter, design the flow from StasisStart through playback to Hangup.
Record the REST and WebSocket contract, correlation, reconnect, and cleanup separately.
Authentication comes from the project secret store. A URL that contains a credential must not enter a log.
Local changes and contract tests only. A live call or a PBX change is not allowed.
```

Match [ARI](references/ari.md), [ARI in .NET](references/ari-dotnet-websocket-stasis.md), and [the implementation samples](references/code-examples.md) to the real version and library. A successful playback request or AMI Originate only means the operation was accepted. Events and media must prove the actual result.

### Scenario 4: read-only troubleshooting on Linux

Run these only in an authorized shell that has Asterisk and CLI access. The output can contain a call or endpoint identifier and must be masked before it is shared:

```bash
asterisk -rx "core show version"
asterisk -rx "pjsip show endpoints"
asterisk -rx "core show channels"
asterisk -rx "pjsip show channelstats"
```

Output depends on the version and the loaded modules. Channel statistics are one piece of evidence, not proof of two-way audio. A packet capture with `sngrep` or `tcpdump` creates a file and sensitive data. Decide the destination, duration, filter, retention, and permission before running it. Exact diagnostic commands are in [the Linux reference](references/linux-asterisk-command-reference.md) and [the runbooks](references/troubleshooting-runbooks.md).

## 3. Common Asterisk CLI commands

| Command | Use | Expected output |
|---|---|---|
| `pjsip show endpoints` | Status of extensions and trunks | Name, Avail or Unavailable, and AOR |
| `core show channels` | Active calls at this moment | Active lines and channels |
| `queue show <queue_name>` | Queue, agents, and callers waiting | Logged-in users and waiting calls |
| `module reload res_pjsip.so` | Reload request; changes state and needs explicit permission | Output and effect depend on version and configuration; it does not guarantee zero interruption |
| `logger reload` | Apply logger settings again; needs permission | Reload result; it does not guarantee log rotation |

## 4. Safety boundaries

1. Toll fraud: international or outbound trunks must not be open in default contexts such as `default` or `from-sip`.
2. Separate media and signaling: discover the RTP range from the real `rtp.conf` and limit it to allowed peers. `10000-20000` is only a common example.
3. Secrets: credentials, full numbers, recordings, and PII do not go into Git, chat, fixtures, or logs. The secure injection method must actually be supported by the project deployment.
4. Live PBX changes: reload, restart, Originate, transfer, credential change, or firewall change needs explicit permission for that environment and that operation. Installing the skill is not that permission.
5. Call control: bounded retry only for safe operations, idempotency and correlation, cancellable I/O, UTC, and cleanup at the adapter boundary.

## 5. Install

```bash
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-asterisk-voip
```

This needs Node.js with `npm` and permission to change the local skill catalog. Installing the skill does not install or configure Asterisk, FreePBX, a runtime, a trunk, or test tools. After installation, check the path, [SKILL.md](SKILL.md), and the references, then name the skill and the scenario in the agent request.

## 6. Output and evidence

The result must state the version and assumptions, the affected adapters and consumers, code or config changes, configuration keys without secret values, risk and rollback, and the real test status. This skill does not produce a fixed output file or a ready PBX. The samples are patterns.

These structural checks run from the repository root with Python 3 that supports the type annotations used by the scripts:

```bash
python skills/karavi-asterisk-voip/scripts/verify-doc-coverage.py --skill skills/karavi-asterisk-voip --matrix skills/karavi-asterisk-voip/references/coverage-matrix.md
python skills/karavi-asterisk-voip/scripts/verify-examples.py --skill skills/karavi-asterisk-voip
```

The first script checks matrix domains, files, metadata, and router links. The second checks headings, sample fences, and required words in the Linux reference. Neither compiles C# nor tests a call or RTP. Both return `0` on success and `1` on failure. [build-doc-index.py](scripts/build-doc-index.py) is a separate JSON generator with `--source` and `--output`. It writes a file and is not required for ordinary use.

Product evaluation covers parsing and mapping, auth and timeout, duplicate action, disconnect and reconnect, hangup cleanup, registration, routing, and two-way media. [The Test Suite](references/testing-asterisk-test-suite.md) and [SIPp, load, and fault](references/testing-sipp-load-faults.md) are guides, not a claim that those tests ran. Report a missing PBX, trunk, account, or network path with a resume condition. Do not treat a static check as proof that a call is healthy.

## 7. Reference map

- [Coverage matrix and official sources](references/coverage-matrix.md), [version compatibility](references/version-compatibility.md), [Asterisk 16](references/asterisk-16-legacy-compatibility.md), [Asterisk 24](references/asterisk-24-version-matrix.md)
- [Fundamentals](references/fundamentals.md), [build, backup, and rollback](references/build-deployment-operation.md), [hardening](references/security-hardening.md)
- [AMI](references/ami.md), [AMI contract in .NET](references/ami-dotnet-client-contract.md), [.NET architecture](references/dotnet-asterisk-implementation.md)
- [Dialplan and IVR](references/dialplan-ivr.md), [FreePBX, call files, and recording](references/dialplan-freepbx-callfile-recording.md), [queues and monitoring](references/queue-chanspy-recording-monitoring.md)
- [RTP and media](references/rtp-media-codecs.md), [WebRTC and WSS](references/sip-wss-webrtc-webphone.md), [CDR and CEL](references/cdr-cel-realtime.md), [observability](references/troubleshooting-observability.md)
- [Project integration matrix](references/karavi-project-integration-matrix.md), [example project](references/example-projects.md), [full topic router](SKILL.md)

Official [Asterisk](https://docs.asterisk.org/) documentation is the protocol reference. A third-party library is only an implementation dependency, and its wire behavior must be tested on the target version.

## 8. License

[Apache-2.0](LICENSE)
