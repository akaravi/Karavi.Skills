# Security, permissions, and multi-tenancy

## Model

Authentication, authorization, RBAC, permission-based access, multiple
simultaneous roles, dynamic access levels, and page-, component-, action-,
field-, record-, tenant-, and workflow-level permissions.

Demo roles: `SystemAdmin`, `SystemSupport`, `TenantAdmin`, `Agent`, `SiteUser`,
`ContentEditor`, `ContentReviewer`, `ReadOnlyUser`. A single user may hold
several roles at once; document resolution and conflict rules (most restrictive
wins for destructive operations, additive for read scopes, explicit deny
overrides grant unless the policy says otherwise).

## Enforcement

- Server-side evaluation is the only enforcement. Hidden or disabled UI is a
  convenience layer.
- Record and tenant identifiers are validated on every request; an unauthorized
  identifier returns not-found or forbidden, never data.
- Sensitive fields are masked in lists, exports, previews, error payloads, and
  screenshots. Masking is consistent across every mode and every export format.
- Input is sanitized; output is encoded. The UI never renders untrusted HTML.
- Safe error responses: no stack trace, no internal path, no token, no SQL. A
  correlation identifier is shown instead.
- Rate-limit responses have a first-class state with retry guidance.
- Session expiry is detected and handled without losing safe user intent.

Request path, in order: authenticated? else `401`; tenant and record authorized?
else `403` or a safe `404`; action and fields permitted? else `403`; then
validate and execute a scoped operation, filter the response to permitted
fields, and write the audit entry. A response is never assembled before the
permission decision.

## Multi-tenant

Multiple organizations, tenant selector and switching, tenant-specific users,
roles, permissions, data, settings, branding, themes, dashboards, workflows, and
audit logs. Cross-tenant leakage is prevented by scope checks at the data
access layer, tested by direct access to an unauthorized tenant or record
identifier.

On tenant switch: clear or repartition caches, reset in-flight queries, discard
the previous tenant's drafts, and partition offline storage per user and tenant.

## Simulated authorization

The mock API enforces simulated permissions so demos behave correctly.
Document, in the UI and in the docs, that simulated authorization is not
production-grade security. The permission simulator must not bypass the mock
API's own checks; it switches the acting subject, not the enforcement.

## Audit

Permission changes, role assignments, tenant switches, sensitive-field access
where policy requires it, exports, and bulk operations are audited with actor,
tenant, target, action, timestamp, and result. Audit data is masked and
read-only for ordinary roles.

## Verification

- Unauthorized route and unauthorized record identifier both denied.
- Field-level permission tested per role set, including export output.
- Multi-role user resolved according to the documented rule.
- Tenant isolation test attempts a cross-tenant read and write.
- Masked value never appears in DOM, network payload, export, or log.
