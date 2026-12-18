# Interexa — System Architecture Principles

## Ecosystem placement

Interexa is a product within the Jamilsoft Technologies ecosystem, not an independent ecosystem. Jamilsoft Technologies provides the organizational, strategic, and portfolio-level direction. Interexa remains a distinct product with its own domain model, user experience, and modular implementation.

| Jamilsoft component | Relationship to Interexa |
|---|---|
| Jamilsoft Technologies | Parent company/technology ecosystem responsible for strategic direction and portfolio governance. |
| Jamilsoft Studio | Development and production environment that may be used to build and maintain Interexa. |
| JamilX | Separate PHP framework and origin of the Interexa framework fork. Interexa will not depend on ongoing upstream JamilX updates. |
| Interexa Framework | Interexa-owned PHP framework forked from JamilX, gradually renamed and evolved exclusively for Interexa. |
| Interexa | Intelligent discovery and connection platform within the Jamilsoft product portfolio. |

Interexa may integrate with relevant Jamilsoft products and shared services through explicit APIs and contracts. Preserve modular boundaries; ecosystem integration does not require a monolith and does not create an upstream framework dependency.

## Confirmed framework and backend direction

### Ownership and lineage

- The Interexa backend will use **PHP 8+**.
- Its framework will originate as a fork of JamilX.
- The fork becomes an independently maintained, Interexa-owned codebase.
- The framework identity will transition gradually: JamilX naming and internal structures may remain temporarily where practical, followed by a deliberate transition to **Interexa Framework**.
- The framework is **exclusively for Interexa**. It is not intended to remain a general-purpose framework or to support unrelated applications.
- Interexa will not automatically receive JamilX updates. Framework changes, maintenance, security fixes, compatibility decisions, versioning, documentation, and releases are Interexa's responsibility.
- Any future selective reuse or porting of upstream JamilX code requires an explicit decision and review; no upstream synchronization is assumed.

### Architectural consequences

1. Treat the fork as an independent product codebase, not as a downstream installation that tracks JamilX.
2. Establish clear ownership of the repository, release process, issue tracking, documentation, and security maintenance.
3. Preserve useful inherited foundations where they serve Interexa; redesign or remove components that do not.
4. Avoid premature rewriting. First understand the inherited framework, identify dependencies, and migrate naming and internals in controlled stages.
5. Keep framework infrastructure separate from Interexa domain modules, even though both are developed for this one platform.
6. Design extension points around Interexa's actual domains rather than supporting hypothetical third-party applications.
7. Treat PHP 8+ as the confirmed runtime baseline; select the minimum supported PHP 8.x release and compatibility policy before implementation depends on them.

### JamilX foundation review — `Jx-with-webSocket`

A source-level review of the JamilX `Jx-with-webSocket` branch was completed on 2026-12-18 to test its suitability as the starting point for Interexa Framework.

**Assessment:** suitable as the inherited foundation, subject to controlled evolution and verification. The review supports preserving the JamilX architectural model rather than replacing it with an unrelated conventional MVC architecture.

Inherited structures worth retaining and evolving:

- The HTTP request lifecycle and convention-based `JX_Route` / Service dispatch.
- The Service, Action, Container, and Prototype conventions.
- The `Apps/` modular application structure.
- The `scripts/` extension-loading boundary for optional infrastructure.
- The CLI, database migration, and task-oriented foundations where verified fit is established.

The branch's WebSocket design is deliberately independent of the normal HTTP lifecycle: its scripts entry point is side-effect free and its server is intended to run as a separate PHP CLI process. This is an architectural scaffold, **not an implemented WebSocket server**. Listener, handshake, frame handling, connections, dispatch, authentication, security controls, automated tests, and deployment verification remain unimplemented or unverified.

The branch also contains a Task Engine and an Amelio integration. The Task Engine is a promising workflow foundation, but it does not by itself establish durable queues, persistent execution, retries, rollback, or authorization. Amelio is an available integration candidate, not a confirmed requirement that Interexa must adopt; Interexa's domain intelligence, discovery, ranking, and suitability logic must remain distinct from model/provider execution infrastructure.

**Required controlled evolution before production reliance:**

1. Improve route registration, collision handling, HTTP method support, parameters, middleware, and API versioning without discarding the inherited routing model.
2. Replace or constrain unrestricted class/file discovery with predictable module registration and dependency/loading rules as the codebase grows.
3. Establish explicit domain/application logic boundaries for complex areas such as wallets, identity, permissions, and discovery.
4. Review authentication, authorization, session handling, privacy enforcement, and auditability independently; branch presence is not proof of production readiness.
5. Verify Task Engine execution semantics and add durable execution facilities only where Interexa workflows require them.
6. Implement and test WebSocket transport and security before treating real-time communication as an available capability.
7. Resolve PHP compatibility: the branch documentation identifies PHP 8.1+ for its current Task Engine/Fiber usage, while the Interexa baseline remains PHP 8+ until a minimum supported 8.x release is explicitly selected. The branch also contains an outdated PHP 7.3 hosting handler that must not define Interexa's runtime policy.

This is a source-level architecture review, not a complete code audit, runtime test, security audit, or decision to copy the branch unchanged. Interexa owns the fork and must selectively retain, adapt, replace, or omit inherited components.

### Conceptual backend layers

The following is a directional decomposition, not a finalized code or deployment structure:

- **Framework core:** application bootstrap, configuration, routing, request/response handling, error handling, database abstraction, security primitives, logging, and shared infrastructure.
- **Interexa domain modules:** identity, profiles, interests, personal context, goals/capabilities, entities, Interns, connections, communities, discovery, opportunities, wallets, trust, notifications, communication, administration, and integrations.
- **Specialized capabilities:** intelligence/model orchestration, semantic search, recommendation processing, real-time communication, background jobs, analytics, and external data ingestion. These may begin inside the application and be separated only when justified by operational or technical needs.

Do not treat this conceptual layering as a decision to use microservices.

## Architectural principles

1. **Modularity:** domains should have clear responsibilities and stable interfaces.
2. **Interoperability:** use explicit APIs and event contracts for integrations.
3. **Evidence provenance:** preserve where data came from, when it was observed, and how it was validated.
4. **Identity separation:** users, organizations, content objects, Interns, opportunities, and financial accounts are distinct domain concepts.
5. **Policy enforcement:** privacy, audience boundaries, wallet permissions, and agent autonomy must be enforced server-side.
6. **Auditability:** consequential changes and actions should have traceable records.
7. **Reversibility:** support correction, withdrawal, cancellation, and recovery where possible.
8. **Contextual intelligence:** ranking and recommendations should use context without confusing suitability with global quality.
9. **Progressive maturity:** build toward the full platform, with foundations designed to support later capabilities.
10. **No undocumented assumptions:** mark unresolved technical decisions as open rather than presenting guesses as confirmed architecture.
11. **Framework independence:** Interexa's runtime and release lifecycle must not rely on automatic upstream JamilX changes.
12. **Purposeful scope:** framework complexity should be justified by Interexa requirements, not by a need to serve unrelated applications.

## Conceptual domain map

- Identity and account management.
- User and organization/entity profiles.
- Interest taxonomy, ontology, and semantic graph.
- Personal context and capability graph.
- Goals, pathways, and actions.
- Content and entity catalogue.
- Intern publishing and interaction lifecycle.
- Connections and relationship management.
- Communities.
- Discovery, search, feeds, and recommendations.
- Opportunities and resource contributions.
- Wallets, transfers, and transaction records.
- Trust, verification, reputation, moderation, and fraud intelligence.
- Notifications and communication.
- Integrations and external data ingestion.
- Analytics, observability, governance, and administration.

This is a conceptual domain map, not a finalized service decomposition or database schema.

## Interest graph and ontology

Confirmed survey decisions:
- **Interest representation:** hybrid. Interests are human-readable at the surface and internally represented as structured semantic entities.
- **Graph organization:** hybrid hierarchy plus semantic graph. Taxonomy provides broad categories and subcategories; typed graph relationships connect concepts across categories.
- **Ontology governance:** hybrid intelligent governance. AI may propose concepts and detect duplicates or contradictions; users may introduce interests and corrections; community may contribute assessments; domain experts validate specialized or sensitive classifications; administrators oversee policy and governance; automated controls monitor quality and manipulation.
- **Relationship expressiveness:** fully expressive relationship intelligence. Relationships may be typed, directional, weighted, contextual, temporal, conditional, evidence-backed, confidence-scored, and multidimensional. New relationship types may be discovered, subject to ontology governance.

A proposal is not automatically a validated concept. Provenance, evidence, validation state, and revision history must be preserved.

Example: Technology → Programming → Python can be a taxonomy path, while Python may also enable Data Science, be used for Automation, relate to SQL, and be a prerequisite for some Machine Learning pathways.

## Feed relationship terminology

The user wants two directional connection measures, distinct from topic interests:

- **Interested in you:** users/entities interested in or connected to this user (inbound).
- **You're interested in:** users/entities this user is interested in or connected to (outbound).

Compact UI labels under consideration: **Connected by** and **Connected to**. Final terminology remains open. Avoid using the word “Interests” alone for these counts because it is also used for semantic topics.

## Remaining technology decisions

Only the backend language and framework lineage/ownership/scope have been decided so far. The following remain open and must not be inferred from the PHP/JamilX-fork decision:

- Minimum supported PHP 8.x release and supported runtime matrix.
- Framework internal architecture, routing conventions, module loading, dependency management, and testing strategy.
- Frontend language, framework, rendering strategy, and client architecture.
- API style and versioning.
- Specific MySQL/MariaDB engine/version, schema conventions, and migration policy.
- Dedicated search engine, semantic/vector retrieval technology, and indexing strategy.
- Exact cache, queue, file-storage, polling, and optional WebSocket implementation details.
- Detailed identity, authorization, session, and external-provider policies.
- AI/model stack and model-serving architecture.
- Shared-hosting provider capabilities, deployment procedure, backup retention/restoration, and expanded observability.
- Exact integration contracts with Jamilsoft products and services.
- Whether specialized capabilities should run in-process or as separate services.

These decisions should be evaluated against Interexa's functional requirements, operating constraints, security, maintainability, and long-term ownership.


## Confirmed frontend direction — 2026-12-18

The frontend technology discussion established the following user-selected architecture:

### Platform and rendering architecture

- **Platform strategy: progressive multi-platform.** Begin with a responsive web application, progress toward an installable PWA, and expand into native Android/iOS experiences when justified. The shared backend and product logic should remain consistent, while interfaces may be platform-specific.
- **Rendering strategy: modular hybrid.** Use server rendering where it benefits public and search-indexable pages, and independently managed client-side modules for interactive application experiences. Do not force the entire platform into one SPA or require every page to use the same rendering mode.

### Core frontend technology

- **UI library: React.**
- **Application tooling and routing: React Router + Vite.**
- **Primary language: TypeScript.**
- **Styling: hybrid.** Tailwind CSS, CSS Modules, and native CSS may be combined according to the component's needs.
- **Component architecture: shared + modular.** A shared design system provides common components and design standards; individual modules own their specialized components.

### State management

**Hybrid state management** is selected. Separate component-local state, shared application state, server/API state, persistent preferences, and real-time state according to responsibility. React Hooks, a lightweight shared store, a server-state/query tool, browser storage, and dedicated real-time state are candidate implementation mechanisms. Specific supporting libraries (including Zustand and TanStack Query) are proposals, not yet individually approved selections.

### API communication

**Hybrid API architecture** is selected. REST is appropriate for ordinary request/response operations; WebSocket is appropriate for real-time messaging, notifications, and live collaboration; other specialized protocols may be introduced only where a concrete requirement justifies them. This decision does not select a specific REST schema, API versioning policy, WebSocket implementation, or additional protocol.

### Architectural implications

1. Keep the React frontend and PHP-based Interexa Framework independently deployable/buildable where practical, integrated through explicit API contracts.
2. Keep public/search-indexable content and highly interactive experiences free to use different rendering strategies.
3. Define shared design tokens and accessibility/interaction standards for all modules.
4. Keep module-specific UI and state concerns inside their owning modules unless a capability is genuinely cross-cutting.
5. Do not place secrets, authoritative permissions, wallet balances, or consequential business rules in trusted client state; enforce these in the backend.
6. Treat PWA and native application capabilities as progressive platform expansions, not as reasons to duplicate domain logic.
7. Confirm server-rendering delivery mechanics, deployment boundaries, API contracts, and exact supporting libraries during detailed frontend engineering.

These choices establish the frontend foundation. They do not yet constitute a complete frontend implementation specification or production-readiness approval.


## Confirmed infrastructure direction — 2026-12-18

The infrastructure discussion established the following user-selected initial direction. These choices describe the intended architecture and deployment constraints; they do not imply that every supporting service has already been implemented or is available on the initial host.

| Area | Confirmed direction | Implementation boundary |
|---|---|---|
| Primary database | **A — MySQL / MariaDB** | The specific engine and minimum version remain open. |
| Cache and performance | **D — Hybrid** | Redis may provide caching and suitable in-memory data structures; MySQL/MariaDB remains the durable record store. Introduce Redis when the hosting environment supports it and actual requirements justify it. |
| Search and semantic retrieval | **D — Hybrid** | Use database queries/native search for structured and ordinary search; add dedicated search/retrieval infrastructure when required. The search engine and vector technology remain open. |
| Background jobs and queues | **D — Hybrid** | Use database- or Redis-backed queues initially as hosting permits; introduce a dedicated broker only when justified. Queue implementation remains open. |
| File and media storage | **A — Local server storage for now** | Keep storage behind an abstraction so object storage can be introduced later. Protect uploads, validate files, and keep metadata in the database. |
| Real-time infrastructure | **D first, A when necessary** | Start with HTTP polling. Implement an independent native PHP WebSocket process only when polling is insufficient and hosting permits persistent processes. |
| Security and identity | **C — Hybrid** | Native Interexa identity and security, with optional external identity-provider integrations. Authentication and authorization remain distinct responsibilities. |
| Hosting and deployment | **A — Shared hosting** | Design around shared-hosting constraints; do not make Redis, persistent workers, custom daemons, or WebSocket processes mandatory for initial operation. |
| Monitoring, backups and disaster recovery | **A — Basic** | Initial scope is application error logs and basic database backups with manual management. |
| Testing and quality assurance | **A — Manual testing** | Initial scope is manual workflow, permissions, error-condition, and data-integrity testing. |

### Hosting and graceful-degradation requirements

The initial deployment target is shared hosting. The application must therefore distinguish core capabilities from optional infrastructure services. Where Redis, cron, persistent workers, custom server configuration, or long-running WebSocket processes are unavailable, the application must retain a workable baseline using supported PHP, MySQL/MariaDB, local storage, and HTTP requests.

Do not assume that shared hosting provides a Redis service, reliable scheduled execution, persistent CLI workers, or WebSocket process support. Verify actual hosting capabilities before depending on them.

### Data and security safeguards

- MySQL/MariaDB is the durable source of truth for authoritative application records.
- Redis, if introduced, is supplementary; cache loss must not destroy authoritative records.
- Store uploaded files outside executable application paths where possible; generate storage names, validate file type and size, enforce access controls, and store file metadata in the database.
- Keep authentication separate from authorization. Enforce permissions, privacy, wallet rules, and consequential actions on the server.
- Preserve auditability for consequential operations, especially identity, permissions, and wallet transactions.
- Basic backup selection does not remove the need to define a workable restoration procedure before production data is entrusted to the platform.

### Decisions still open

- MySQL versus MariaDB, minimum database version, schema conventions, and migration policy.
- Redis availability, deployment, key/TTL conventions, and cache invalidation.
- Dedicated search engine, indexing strategy, semantic/vector retrieval technology, and synchronization.
- Queue implementation, worker execution model, retry policy, idempotency, scheduling, and failure handling.
- File storage abstraction details, upload limits, retention, backup coverage, and eventual object-storage migration.
- Polling intervals and event/update contracts; WebSocket protocol, authentication, deployment, and process supervision if later required.
- Native identity model, account recovery, session policy, authorization model, external identity providers, and security controls.
- Actual shared-hosting provider capabilities, PHP/database versions, deployment process, and resource limits.
- Backup frequency, retention, off-server copies, restoration testing, and expanded monitoring.
- Manual test procedures, test records, release criteria, and any later adoption of automated/security/performance testing.

These are open engineering specifications, not additional user selections. The assistant's earlier recommendations for more advanced backup and testing approaches were not selected; the confirmed initial choices remain **A — Basic monitoring/backups** and **A — Manual testing**.

## Confirmed backend engineering decisions — 2026-12-18

The detailed backend specification has begun. The following choices are user-confirmed:

### Runtime and database
- **PHP minimum:** PHP 8.2.
- **Database engine:** MySQL.
- **Minimum MySQL version:** open pending compatibility checks against the intended shared-hosting environment.
- **Database access:** support both MySQLi and PDO. Preserve MySQLi in inherited JamilX components that use `$Jx_db`; use PDO for new Interexa upgrades and newly developed components. Both access methods connect to the same primary MySQL database. Avoid a forced rewrite of inherited code.

### Database organization and schema evolution
- **Database topology:** one primary database with logically separated, module-owned tables. No separate database per module by default.
- **Migrations:** PHP migration runner executing version-controlled SQL migration files. Track unique migration identifiers and execution state; execute migrations in a controlled sequence and protect against unintended re-execution. Destructive changes require particular care and authorization.
- **Transactions:** use database transactions for operations involving multiple related database changes wherever supported and appropriate. Commit only after all required transactional changes succeed; roll back on failure. External side effects require suitable coordination because they cannot automatically participate in a MySQL transaction.

### Naming and identifiers
- Establish an **independent Interexa database naming standard** rather than allowing legacy JamilX conventions to dictate new schema design.
- Use **module-specific table prefixes** to make ownership clear (illustrative examples: `auth_users`, `project_items`, `wallet_transactions`). The final module vocabulary and detailed naming grammar remain to be specified.
- Use a **hybrid identifier strategy**: auto-incrementing internal primary keys plus public UUID/ULID identifiers. The exact public identifier format and indexing policy remain open.

### Remaining backend engineering decisions
The following remain open: minimum hosting-compatible MySQL version; detailed naming grammar and module prefix registry; UUID versus ULID for public identifiers; key lengths and index strategy; migration rollback/forward-fix policy; PDO connection and error-handling conventions; transaction boundaries and external-side-effect coordination; and the detailed framework, API, security, testing, and deployment specifications.

## Confirmed database engineering specification — 2026-12-18

The detailed backend specification has confirmed the following database decisions:

- **Runtime:** PHP 8.2 minimum.
- **Database engine:** MySQL. Minimum supported MySQL version remains open pending shared-hosting compatibility checks.
- **Access methods:** Preserve MySQLi in inherited JamilX components using `$Jx_db`; use PDO for new Interexa upgrades. Both access the same primary MySQL database; no forced rewrite.
- **Database organization:** One primary database with logically separated, module-owned tables.
- **Schema management:** PHP migration runner with version-controlled SQL migrations.
- **Transactions:** Use transactions for operations involving multiple related database changes, with appropriate exceptions for external side effects. Commit only after the required transactional work succeeds; roll back on failure. External side effects require separate coordination.
- **Naming:** Independent Interexa database naming standard with module-specific table prefixes.
- **Identifiers:** Hybrid identifiers: internal auto-incrementing integer IDs and public UUID v7 identifiers.
- **Relationships:** Hybrid integrity enforcement. Use MySQL foreign-key constraints where appropriate; handle special relationships at application level, with PHP-side validation regardless.
- **Connections:** One shared primary database connection by default. Separate connections are permitted when technically justified.
- **Configuration:** Reuse the existing JamilX configuration system. Extend it only for genuine Interexa requirements rather than introducing a competing configuration system.
- **Database diagnostics:** Detailed database errors are selected for development/debugging. Do not expose SQL statements, credentials, or sensitive database details to ordinary public users in production; use controlled diagnostics and safe public-facing errors.
- **Database outages:** Combine retry and graceful degradation. Retry only appropriate transient connection failures, fail safely when recovery is unsuccessful, and keep database-independent features available where possible. Do not blindly retry non-idempotent writes.

### Remaining database engineering details

The following remain open: minimum MySQL version; exact naming grammar and module prefixes; migration locking and failure recovery; foreign-key exceptions and deletion policies; connection lifecycle/pooling details; configuration extension details; logging/diagnostic access controls; retry limits/backoff and operation idempotency; and the exact scope of graceful degradation. Shared-hosting capabilities must be verified before relying on optional services or runtime features.

## Confirmed backend engineering decision — database backups

**Selected: A — Manual backups.** Database backups are initiated manually by an authorized administrator when needed. Automated scheduled backups, point-in-time recovery, off-site replication, and automated restoration testing are not part of the currently selected backup strategy. Backup procedures, access controls, retention, storage location, and restoration verification remain implementation details to define. This records the selected scope; it does not imply that backups are already configured or tested.
