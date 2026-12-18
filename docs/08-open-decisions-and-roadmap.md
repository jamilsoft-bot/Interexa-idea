# Interexa — Open Decisions and Development Roadmap

This document prevents unresolved matters from being mistaken for established requirements.

## Current survey position

- Q6–Q20 have recorded decisions.
- Q13 selected the combined social, economic, and productive interaction scope (A+B+C); custom interaction types from option D were not selected.
- Q14 selected intelligent participation (D): Interexa may identify and invite useful contributors, while users can independently initiate permitted interactions, subject to privacy and permissions.
- Q15 selected adaptive contribution structure (D): Interexa chooses an appropriate level of structure based on Intern purpose; informal interactions remain informal while suitable projects/collaborations can use structured workflows.
- Q16 selected joint agreement (C): authors and contributors jointly agree on contribution structure and changes; Interexa may facilitate.
- Q17 selected author decision authority (A): when participants disagree about contribution requirements, deadlines, or changes, the Intern author has final decision-making authority over the contribution structure.
- Q18 selected conditional withdrawal (B): contributors may withdraw, but existing commitments must first be resolved.
- Q19 selected contributor takeover of an abandoned Intern, subject to a required vote (B).
- Q20 selected all contributors as eligible voters, regardless of current activity (A). The qualifying-contributor definition, quorum, threshold, timing, and scope of transferred authority remain open.
- Survey status: paused. Q21 has been presented but not answered; resume there when the user returns to the survey.

## Survey checkpoint — 2026-12-18

The survey is paused after Q20. Q21 has been presented but remains unanswered. No Q21 option is selected. Resume from Q21 when explicitly requested.

## Confirmed technology direction — 2026-12-18

The user established the following decisions during the separate technology-stack discussion:

1. **Backend language/runtime: PHP 8+.**
2. **Framework origin: JamilX fork.** Interexa will fork JamilX as the starting point for its backend framework.
3. **Ownership and independence:** the fork becomes an independently maintained, Interexa-owned codebase. It will not automatically receive upstream JamilX updates.
4. **Framework identity:** transition gradually from inherited JamilX naming and internal structures to the name **Interexa Framework**.
5. **Framework scope:** exclusively for Interexa. It is not intended to remain a general-purpose framework or support unrelated applications.
6. **Maintenance responsibility:** Interexa owns framework evolution, security maintenance, compatibility decisions, versioning, documentation, and releases.

PHP 8+ is confirmed as the runtime baseline. The minimum supported PHP 8.x release and runtime compatibility matrix remain open. The decisions do **not** settle framework internals, frontend stack, database, API architecture, specialized service technologies, or deployment topology. Selective future reuse of upstream JamilX code is not assumed and would require an explicit decision.

## Backend foundation checkpoint — 2026-12-18

**Status: foundational backend requirements passed; detailed backend engineering specification remains open.**

The separate technology-stack discussion and source-level review of JamilX `Jx-with-webSocket` establish a coherent backend foundation:

- PHP is the selected backend language, with PHP 8+ as the current baseline.
- JamilX is the selected framework origin; its fork becomes independently owned and maintained as Interexa Framework.
- The framework is exclusive to Interexa, transitions gradually from inherited JamilX naming, and does not automatically track upstream JamilX.
- The inherited Service / Action / Container / Prototype model, Apps modularity, scripts extension boundary, and useful CLI/database/task foundations are suitable to preserve and evolve.
- The existing HTTP routing model should be evolved incrementally, not replaced wholesale by an unrelated architecture.
- WebSocket is planned as an optional independent CLI process, not a dependency of normal HTTP operation. The current branch contains scaffolding and plans, not a working WebSocket server.
- The Task Engine is a candidate workflow foundation requiring further verification and, for durable workflows, additional persistence/reliability capabilities.
- Amelio integration exists in the reviewed branch but has not been selected as a mandatory Interexa dependency. Interexa domain intelligence remains a distinct responsibility.

This checkpoint means the **choice of backend language, framework lineage, ownership model, scope, and broad architectural foundation is sufficiently established to move on from foundational backend selection**. It does not mean backend implementation is complete or production-ready.

### Remaining backend engineering decisions and verification

- Minimum supported PHP 8.x version and runtime compatibility matrix. The reviewed branch documents PHP 8.1+ for its current Fiber-based Task Engine; this must be reconciled with the broad PHP 8+ baseline before implementation relies on those features.
- Routing enhancements, module registration/loading, dependency rules, and framework internal contracts.
- Database engine, data model, migrations, transaction strategy, and data-access approach.
- Authentication, authorization, sessions, identity federation, privacy enforcement, and audit trails.
- Durable background execution, queues, retries, scheduling, failure recovery, and observability.
- WebSocket protocol implementation, security, process supervision, hosting feasibility, and integration boundary.
- API conventions/versioning, cache, search/vector retrieval, file/object storage, and event infrastructure.
- Automated testing, security review, deployment, backup, scaling, and disaster recovery.
- Selective adoption, adaptation, or omission of individual components from the JamilX branch.

The JamilX branch assessment is recorded in [System Architecture Principles](02-system-architecture.md). It is a source-level suitability review, not a complete runtime, security, or production-readiness audit.

## Known open product decisions

### Interns and publishing
- Exact meaning of the “project, course (entities only)” format note.
- Detailed Intern editing, deletion, archiving, expiry, versioning, and moderation lifecycle.
- Detailed interaction mechanics, contribution workflows, invitation/acceptance rules, progress tracking, initiation permissions, and participation eligibility.
- Triggers and templates for structured contributions; milestones, deliverables, progress tracking, and completion criteria.
- Boundaries of author decision authority, dispute handling, and platform-level protections.
- How existing commitments are identified and resolved before contributor withdrawal, including deliverables, handover, deadlines, and renegotiation.
- How author inactivity/abandonment is established and challenged.
- Precise definition of a qualifying contributor for voting (all contributors are eligible regardless of current activity).
- Quorum, threshold, abstentions/ties, voting period, notification, and authority transfer when contributors seek control of an abandoned Intern.
- How contribution agreements and changes are recorded and communicated.
- How disagreements are escalated or reviewed where appropriate.
- Whether Interns can be reshared, quoted, embedded, or collaboratively authored.
- Detailed audience options, defaults, and per-format restrictions.
- How authors may revise audience boundaries after publication.

### Connections and feed
- Final terminology for inbound/outbound relationship counts.
- Exact relationship semantics: follow, interest, connection, subscription, or multiple relationship types.
- Feed surfaces, ranking formula, freshness/chronology balance, diversity, and user controls.
- Whether users can tune feed objectives or explain why an Intern was shown.

### Wallets
- Token issuance and acquisition.
- Token conversion to cash, rates, fees, and settlement.
- Gift rules and lifecycle.
- Whether wallet-to-wallet conversion is ever allowed.
- Transaction limits, disputes, reversals, compliance, accounting, and eligibility.

### Ontology and intelligence
- Taxonomy root categories and maintenance processes.
- Ontology versioning and validation thresholds.
- Goal/capability graph schemas.
- Personal context controls, retention, correction, export, and deletion.
- Model strategy, confidence calibration, evaluation, and human review.

### Platform architecture
- Minimum supported PHP 8.x release and supported runtime matrix.
- Framework internals: bootstrap, routing, module loading, configuration, dependency management, database abstraction, security primitives, error handling, logging, testing, and release strategy.
- Frontend language, framework, rendering strategy, and client architecture.
- API style, versioning, and internal/external interface conventions.
- Primary database, graph data strategy, and schema/migration approach.
- Cache, search, vector retrieval, object/file storage, queues, and event infrastructure.
- Real-time transport and background processing.
- Authentication, authorization, sessions, and identity federation.
- AI/model stack, model serving, orchestration, and evaluation.
- Hosting, deployment topology, scaling, backup, disaster recovery, and observability.
- Exact integration contracts with Jamilsoft products and services.
- Whether specialized capabilities should run in-process or as separate services.
- Selective reuse or porting of upstream JamilX code, if ever considered; no automatic synchronization is intended.

### Trust and governance
- Ranking formulas and weights.
- Review and report authenticity.
- Manipulation/brigading detection.
- Verification evidence requirements.
- Appeals, corrections, moderation and enforcement.
- Fraud case handling and user notification policy.

### Operations and business
- Monetization model and pricing.
- Public launch criteria.
- Support, dispute resolution, operational roles, and service commitments.

## Development lifecycle

The established high-level lifecycle is:

1. Interexa foundation.
2. Full platform development.
3. Internal integration.
4. Content/data population.
5. Intelligence development.
6. Functional maturation.
7. Quality/security audit.
8. Public launch.

This is a maturity-oriented lifecycle, not an MVP validation sequence.

## Documentation governance

For every future decision:
- Record the question and exact selected answer.
- Separate confirmed decisions from assistant recommendations.
- Mark assumptions explicitly.
- Keep unresolved details in this document.
- Update affected domain documents when a decision changes.
- Preserve history through Git commits rather than silently overwriting the survey's decision history.


## Frontend foundation checkpoint — 2026-12-18

**Status: foundational frontend architecture selected; detailed frontend engineering specification remains open.**

The user selected the following:

1. **Platform architecture: D — Progressive multi-platform.** Start with a responsive web application, progress toward an installable PWA, and expand into native Android/iOS applications when justified.
2. **Rendering architecture: D — Modular hybrid.** Use server rendering where suitable, especially for public/search-indexable pages, and client-side frontend modules for interactive experiences.
3. **UI library: B — React.**
4. **React application tooling: C — React Router + Vite.**
5. **Primary language: B — TypeScript.**
6. **Styling: D — Hybrid styling.** Combine Tailwind CSS, CSS Modules, and native CSS as appropriate.
7. **Component architecture: C — Shared + modular.** Maintain a shared design system alongside module-owned specialized components.
8. **State management: D — Hybrid state management.** Separate local component, shared application, server/API, persistent preference, and real-time state.
9. **API communication: D — Hybrid API architecture.** Use REST for ordinary operations, WebSocket for real-time experiences, and other specialized protocols only when justified.

The above are confirmed architectural choices. Supporting libraries mentioned during discussion—such as Zustand and TanStack Query—are candidates, not separately approved decisions.

### Remaining frontend engineering decisions

- Exact server-rendering implementation and how it integrates with the PHP backend and Vite build/deployment pipeline.
- Minimum browser support and progressive-enhancement policy.
- PWA manifest, service worker, offline scope, caching, update strategy, and installation experience.
- Native Android/iOS strategy, timing, and whether to share UI code or only domain/API contracts.
- Design system specification, design tokens, typography, iconography, accessibility standards, and visual governance.
- Exact component-library policy and module boundaries.
- Selection of state-management and server-state libraries.
- REST conventions, API schema/contract generation, validation, error handling, authentication transport, and versioning.
- WebSocket protocol, client lifecycle, reconnection, presence, event contracts, and security.
- Forms, validation, internationalization/localization, file uploads, media handling, and notifications.
- Frontend testing strategy, performance budgets, observability, build pipeline, deployment, and release strategy.

The frontend foundation is considered sufficiently established to proceed to detailed engineering decisions. It does not mean frontend implementation is complete or production-ready.


## Infrastructure foundation checkpoint — 2026-12-18

**Status: initial infrastructure direction selected; detailed engineering specifications remain open.**

The user selected the following initial infrastructure direction:

1. **Primary database: A — MySQL / MariaDB.** Specific engine and minimum version remain open.
2. **Cache and performance: D — Hybrid.** Redis complements the relational database; authoritative durable records remain in MySQL/MariaDB.
3. **Search and semantic retrieval: D — Hybrid.** Database-native/structured search plus dedicated search infrastructure when justified. Specific search and vector technologies remain open.
4. **Background jobs and queues: D — Hybrid.** Database/Redis-backed queues initially as hosting permits; dedicated broker only when justified.
5. **File and media storage: A — Local server storage for now.** Preserve an abstraction for possible future object storage.
6. **Real-time infrastructure: D first, A when necessary.** HTTP polling initially; independent native PHP WebSocket process only when necessary and supported by hosting.
7. **Security and identity: C — Hybrid.** Native Interexa identity/security with optional external identity-provider integrations.
8. **Hosting and deployment: A — Shared hosting.** Initial architecture must work within shared-hosting constraints.
9. **Monitoring, backups and disaster recovery: A — Basic.** Application error logs and basic database backups with manual management.
10. **Testing and quality assurance: A — Manual testing.** Manual workflow, permissions, error-condition, and data-integrity checks initially.

### Consequences and constraints

- Do not make Redis, persistent workers, dedicated brokers, custom daemons, object storage, or WebSocket processes mandatory for initial shared-hosting deployment.
- Build graceful alternatives where shared-hosting capabilities are absent.
- MySQL/MariaDB remains the durable source of truth; Redis is supplementary.
- Keep file storage replaceable behind an abstraction.
- Keep native authentication and authorization separate and enforce access rules server-side.
- The selected basic backup and manual testing scopes are the user's decisions; more advanced alternatives remain future possibilities, not current requirements.

### Open engineering specifications

Database engine/version and migrations; Redis deployment and cache policy; dedicated search/vector stack; queue implementation and reliability semantics; file storage abstraction and backup coverage; polling contracts and WebSocket implementation; identity/session/authorization details; actual shared-hosting capabilities; backup retention and restoration procedure; manual test records and release criteria.

The infrastructure foundation is recorded as selected, but this is not a production-readiness approval. The product development survey remains paused at Q21; infrastructure decisions do not answer or advance that survey.

## Backend engineering specification checkpoint — 2026-12-18

User-confirmed decisions to date:
- Minimum PHP version: **PHP 8.2**.
- Database engine: **MySQL**; minimum MySQL version remains open pending shared-hosting compatibility checks.
- Database access: **MySQLi + PDO**. Preserve inherited JamilX components using `$Jx_db`; use PDO for new Interexa upgrades.
- Database organization: **one primary database with module-owned tables**.
- Schema changes: **PHP migration runner + version-controlled SQL migrations**.
- Multi-step data integrity: **transactions for related database changes**, with appropriate exceptions for external side effects.
- Naming: **independent Interexa database naming standard**.
- Table prefixes: **module-specific prefixes**.
- Identifiers: **hybrid internal auto-increment IDs plus public UUID/ULID identifiers**.

Still open: minimum MySQL version; final public identifier format; detailed naming grammar; migration failure/rollback policy; transaction and external-side-effect patterns; and the remaining backend engineering specifications. Verify PHP 8.2 and MySQL compatibility on the intended shared host before implementation depends on them.

The separate product survey remains paused at Q21. These engineering decisions do not advance that survey.

## Backend engineering decisions — database specification

Confirmed on 2026-12-18:

| Decision | Selected direction |
|---|---|
| Minimum PHP | PHP 8.2 |
| Database engine | MySQL |
| Minimum MySQL version | Open pending shared-hosting compatibility checks |
| Database access | MySQLi for inherited JamilX `$Jx_db` components; PDO for new Interexa upgrades |
| Database organization | One primary database; logically separated module-owned tables |
| Schema changes | PHP migration runner and version-controlled SQL migrations |
| Transactions | Transactions for related database changes, with appropriate exceptions for external side effects |
| Naming | Independent Interexa naming standard |
| Table prefixes | Module-specific prefixes |
| Identifiers | Internal auto-increment IDs plus public UUID v7 |
| Relationships | Hybrid: database foreign keys where appropriate; application-level handling for special cases |
| Connections | Shared primary connection by default; separate connections only when justified |
| Configuration | Reuse existing JamilX configuration system |
| Error diagnostics | Detailed database errors for development/debugging; sensitive details must not be exposed to ordinary public users in production |
| Database outages | Retry suitable transient failures and gracefully preserve database-independent functionality; fail safely when recovery fails |

### Follow-up engineering work

- Verify the minimum MySQL version against the actual shared-hosting environment.
- Define module naming grammar and public identifier generation/uniqueness enforcement.
- Specify migration locking, ordering, failure recovery, and rollback strategy.
- Define foreign-key exceptions, deletion/update behaviour, and integrity validation.
- Specify connection lifecycle and any justified separate-connection cases.
- Document how Interexa extends, but does not replace, JamilX configuration.
- Define controlled diagnostic access, production logging, retry/backoff limits, idempotency requirements, and graceful-degradation boundaries.

These are implementation specifications still to be resolved; they do not change the selected architectural decisions.

### Database backup strategy — confirmed

- **Selected: A — Manual backups.** An authorized administrator initiates database backups when needed.
- Scheduled automatic backups, point-in-time recovery, off-site replication, and automated restoration testing are not included in the selected strategy.
- Still to specify: backup procedure/tool, authorized operators, secure storage location, retention, frequency guidance, and how restoration is verified.
- Operational risk: manual backups depend on an administrator remembering to create them. This limitation is accepted as the current decision and must not be silently replaced with automated backup infrastructure.
