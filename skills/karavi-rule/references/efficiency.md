# Efficiency

Keep the existing role structure, ownership, authorization boundaries, and
quality gates. Reduce overhead inside that structure. Load this file only when
a run is over budget.

- Keep default conversational answers short; expand only when the user asks or
  when a material decision, blocker, risk, or verification result needs detail.
- Give prompt optimization only the request and the smallest relevant project
  map or excerpts. Do not inject whole repositories, unrelated rules, full
  transcripts, or tool output that the agent can retrieve itself.
- Preserve full role prompts for dispatch and audit, but show a compact routing
  summary by default; display full prompt text when requested or required by an
  explicitly invoked prompt-panel workflow.
- Keep the prompt optimizer as the existing first-stage role. Use its light
  model and a minimal preflight for routine or read-only requests; do not make
  unrelated specialist calls.
- Use the advisor only for multi-step, ambiguous, high-impact, or cross-domain
  work. Skip it for direct answers and bounded read-only tasks.
- Set a task-specific request budget. Use 4-5 model requests for routine work;
  allow a higher limit only when scope and verification require it. Stop at the
  first completed acceptance condition and summarize the remaining limitation.
- Route expensive reasoning, independent review, and Judge only when the task's
  risk or acceptance requirements call for them. Do not remove or bypass those
  roles when they are required.
