# Relevance mask

This is the selection guide for the seven domains in `karavi-judge`. The mask
stays on the surfaces that actually changed. Do not write a ceremonial report
for a domain that did not change.

## 1. Selection table

| Domain | `relevant` when | Required evidence |
|---|---|---|
| 1. Management & Business | Goals, priority, KPI, cost, or product scope change | Brief, definition of done, value, and residual risk |
| 2. UX/UI | User flow, layout, interaction, theme, or RTL/LTR changes | Mockups, keyboard and focus check, screenshots, and theme parity |
| 3. Frontend | Client components, state, routing, i18n, performance, or browser behavior change | Component tests, a clean build log, and a real browser run |
| 4. Backend & Architecture | API contract, domain model, persistence, concurrency, database, or integration changes | DTO contract, failure-path tests, transaction, and idempotency |
| 5. Infrastructure & Security | Secrets, authentication, security headers, network, containers, logs, resilience, or Deploy | Secret scan, structured log with a trace id, and TLS or firewall policy |
| 6. Quality & Testing | Acceptance criteria, regression tests, test data, or release gates | Unit and integration results, and one error scenario |
| 7. Content & SEO | Visible copy, metadata, index tags, canonical URLs, hreflang, or locale parity | fa/en key parity, metadata, and internal link health |

## 2. `not-relevant`

A domain that did not change is `not-relevant` with one short reason. Do not
invent analysis for it. The mask is one compact document, not seven repeated reports.

## 3. Examples

### SIP trunk and a new authentication method

Only backend, infrastructure, and quality are affected.

1. Management & Business: not-relevant. No revenue, business-scope, or KPI change.
2. UX/UI: not-relevant. The service has no user interface.
3. Frontend: not-relevant. No web or mobile client change.
4. Backend & Architecture: relevant. Digest authentication on PJSIP and separate trunk contexts. PASS when the contract matches the cited SIP behavior.
5. Infrastructure & Security: relevant. Secret environment variables and port 5060 limited to the provider addresses. PASS when no secret is hardcoded.
6. Quality & Testing: relevant. SIPp run with 100 concurrent calls and zero errors. PASS when the regression tests pass.
7. Content & SEO: not-relevant. No public content change.

### Bilingual login form

Frontend, security, UX, content, and quality are affected.

1. Management & Business: not-relevant. Authentication is already on the roadmap.
2. UX/UI: relevant. Keyboard focus, Persian font, and RTL spacing. PASS when those checks pass.
3. Frontend: relevant. Token in an httpOnly cookie and client-rendered errors. PASS when those checks pass.
4. Backend & Architecture: not-relevant. The auth endpoint is already finished.
5. Infrastructure & Security: relevant. Frame and CSP headers, and no password in the browser console. PASS when those checks pass.
6. Quality & Testing: relevant. Failed login and retry limit. PASS when those checks pass.
7. Content & SEO: relevant. fa and en keys match and no hardcoded user-facing string remains. PASS when those checks pass.
