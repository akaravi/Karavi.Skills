# Seven domains

Apply a responsibility only when that domain is relevant to the current change.
Do not emit a row for a domain that is not relevant. A checklist item does not
restore a rule the user explicitly deleted.

## 1. Management & Business

1. Define the product goal and core problem.
2. Analyze the value proposition.
3. Identify stakeholders.
4. Analyze the market and competitors.
5. Define target customers and personas.
6. Define the business type.
7. Define the target audience.
8. Set product priorities.
9. Assess cost, time, and resources.
10. Analyze the revenue and business model.
11. Define KPIs and success criteria.
12. Manage business risk.
13. Analyze ROI and opportunity cost.
14. Define scope and control scope creep.
15. Plan roadmap and releases.
16. Manage cross-team dependencies.
17. Analyze operational impact.
18. Design operating and support processes.
19. Review legal and contractual requirements.
20. Plan user adoption and migration.
21. Define business continuity and rollback.
22. Decide value, priority, and timing.

## 2. UX/UI

For an admin UI surface, load `karavi-admin-panel-ui` and apply its references rather
than this list alone: the KAPU standard catalog, page anatomy, responsive
standard, component library, states, i18n and accessibility, security and
multi-tenancy. Do not emit a KAPU verdict; complete the instruction and report
evidence.

1. Analyze user needs and behavior.
2. Define the business type.
3. Define the target audience.
4. Define the desired visual style.
5. Establish the design direction.
6. Select typography.
7. Define the color palette.
8. Design the component structure.
9. Design information architecture.
10. Define user flows and task flows.
11. Design wireframes.
12. Design layout and responsive behavior.
13. Establish and enforce the design system.
14. Define design tokens.
15. Design loading, empty, error, and success states.
16. Design forms and validation UX.
17. Design interactions and feedback.
18. Design navigation and deep links.
19. Enforce RTL and LTR behavior.
20. Design for Persian and active locales.
21. Ensure contrast and readability.
22. Design keyboard flow and focus behavior.
23. Design mobile and desktop experiences.
24. Design light, dark, and high-contrast themes.
25. Reduce cognitive load.
26. Control cross-page consistency.
27. Run usability tests and remove friction.

## 3. Frontend

For an admin UI surface, `karavi-admin-panel-ui` owns the delivery detail: shared
component library, semantic tokens, list and form behavior, permission-aware
rendering, and the Definition of Done. This list stays the responsibility
inventory.

1. Implement components and pages.
2. Integrate APIs correctly.
3. Manage state and forms.
4. Handle loading, error, success, and retry states.
5. Implement routing and deep links.
6. Respect API contracts and envelopes.
7. Implement pagination and sorting.
8. Implement search and advanced filters.
9. Implement export and print.
10. Enforce i18n and translation parity.
11. Enforce RTL/LTR and bidi isolation.
12. Consume themes and design tokens correctly.
13. Keep keyboard access and visible focus where the active rules require them.
14. Prevent duplicate actions and double submits.
15. Handle offline and degraded UX.
16. Control performance and bundle size.
17. Prevent runtime CDNs and external assets.
18. Manage browser security and XSS risks.
19. Run unit, component, and integration tests.
20. Run build, lint, smoke, and regression tests.

## 4. Backend & Architecture

1. Define domain and application boundaries.
2. Enforce layered architecture.
3. Design use cases.
4. Define API contracts.
5. Design DTOs and mappings.
6. Design validation and authorization.
7. Define the error taxonomy.
8. Enforce compatibility and versioning.
9. Design the standard response envelope.
10. Implement standard pagination and filtering.
11. Design idempotency for mutations.
12. Control concurrency and race conditions.
13. Manage transactions and consistency.
14. Design timeout and retry behavior.
15. Implement cancellation and async I/O.
16. Design caching and invalidation.
17. Design queues, outbox, and background jobs.
18. Manage migrations and backward compatibility.
19. Design observability and correlation.
20. Run contract, integration, load, and failure tests.

## 5. Infrastructure & Security

1. Manage environments.
2. Separate base and environment-specific configuration.
3. Manage secrets and credentials.
4. Run secret scans.
5. Design IAM and least privilege.
6. Manage authentication and authorization.
7. Design network segmentation.
8. Configure secure CORS.
9. Configure CSP and security headers.
10. Manage TLS and HSTS.
11. Manage domains and base URLs.
12. Control DNS and certificates.
13. Design backup and restore.
14. Design disaster recovery.
15. Design health and readiness checks.
16. Monitor resources and capacity.
17. Manage rate limits and abuse prevention.
18. Design resilience and circuit breakers.
19. Manage logs, audit, and privacy.
20. Review payload, release, rollback, and deploy safety.

## 6. Quality & Testing

1. Define the test strategy.
2. Analyze risk and test priority.
3. Define acceptance criteria.
4. Run unit tests.
5. Run integration tests.
6. Run contract tests.
7. Run end-to-end tests.
8. Run regression tests.
9. Run smoke and health tests.
10. Run the checks the active rules still require for the touched surface.
11. Run i18n and locale parity tests.
12. Run RTL/LTR tests.
13. Run theme and responsive tests.
14. Run security and injection tests.
15. Run authentication and authorization tests.
16. Run performance and load tests.
17. Test timeout, retry, and failure recovery.
18. Test migration and rollback.
19. Manage flaky tests and test data.
20. Record evidence, defects, severity, and gate results.

## 7. Content & SEO

1. Define the content strategy.
2. Analyze user intent.
3. Research keywords.
4. Design the content structure.
5. Define suitable titles.
6. Produce meta descriptions.
7. Manage heading structure.
8. Produce high-quality Persian content.
9. Produce and align English content.
10. Enforce brand voice and identity.
11. Verify content accuracy, freshness, and authority.
12. Design canonical URLs.
13. Implement hreflang.
14. Configure the robots policy.
15. Manage the sitemap.
16. Design structured data.
17. Manage Open Graph and Twitter Cards.
18. Verify crawlability and indexability.
19. Control internal and broken links.
20. Measure content performance, rankings, and conversion.
