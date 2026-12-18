# Interexa

**Where Interests Become Connections.**

**Vision:** An intelligent platform that connects people, knowledge, entities, and opportunities through actionable interests.

Interexa is a Jamilsoft Technologies platform: an interest-driven intelligent discovery and connection product within the Jamilsoft ecosystem. It is not an independent platform or ecosystem. It is intended to help people and entities discover relevant knowledge, people, communities, projects, products, services, opportunities, and useful actions based on interests, intentions, goals, capabilities, constraints, and context.

Interexa is **not primarily another social network, marketplace, or directory**. Social publishing, interactions, communities, discovery, and transactions are capabilities within a wider intelligence-led system.

## Product principles

- Understand actionable interests, not just topic labels.
- Connect interests to intentions, goals, capabilities, capability gaps, pathways, actions, outcomes, and feedback.
- Reason with verified personal context and distinguish it from observations and inferences.
- Respect social, local, technical, economic, geographic, temporal, and global constraints.
- Separate global quality/trust from contextual suitability.
- Use evidence-aware ranking and represent uncertainty.
- Learn from explicit corrections, preferences, and permitted behavioral evidence at different strengths.
- Support adaptive agentic assistance within user-defined permissions and risk controls.
- Preserve user control, traceability, privacy, and accountability.

## Jamilsoft Technologies relationship

Interexa is part of the Jamilsoft Technologies product portfolio. Jamilsoft Technologies owns its strategic direction and governs its place within the wider ecosystem. Interexa retains a distinct product identity, domain model, user experience, and modular architecture; product-level distinction does not make it an independent ecosystem or organization.

Interexa may integrate with relevant Jamilsoft products and shared services through clearly defined APIs and contracts. Such integration must preserve modular boundaries and must not create an ongoing framework dependency on JamilX.

## Interexa Framework

The Interexa backend will be built in **PHP** using an independently maintained framework fork originating from JamilX.

The confirmed direction is:

- Fork JamilX and establish the fork as an Interexa-owned codebase.
- Gradually transition the framework's identity and naming from JamilX to **Interexa Framework**.
- Evolve the fork specifically and exclusively for Interexa; it is not intended to remain a general-purpose framework or support unrelated applications.
- Maintain independent development, architecture, versioning, documentation, security maintenance, and releases.
- Do not automatically consume upstream JamilX updates. Any reuse of upstream code in the future would require an explicit decision and review; it is not part of the current update model.
- PHP 8+ is the selected backend runtime baseline.

The framework is distinct from the Interexa platform: it provides the technical foundation on which Interexa's backend and domain modules are built. The framework targets **PHP 8 or later (PHP 8+)**. The precise minimum PHP 8.x release, supported runtime matrix, framework internals, module boundaries, database, frontend stack, and supporting infrastructure remain open unless separately decided.

## Development direction

The target is a mature, full-functional platform developed privately and progressively. This is not an investor-demo or early-validation MVP exercise.

Expected lifecycle:

1. Establish the product and technical foundation.
2. Develop the full platform capabilities.
3. Integrate appropriate Jamilsoft services and products.
4. Populate content, entities, and data.
5. Develop and mature intelligence systems.
6. Test and mature end-to-end functionality.
7. Complete quality, privacy, and security audits.
8. Prepare for public launch.

## Documentation map

- [Vision and product definition](docs/01-vision-and-product-definition.md)
- [System architecture principles](docs/02-system-architecture.md)
- [Intelligence and personal context](docs/03-intelligence-and-personal-context.md)
- [Content, entities, Interns, and feeds](docs/04-content-entities-interns-and-feeds.md)
- [Wallets and value circulation](docs/05-wallets-and-value-circulation.md)
- [Trust, ranking, and safety](docs/06-trust-ranking-and-safety.md)
- [Development survey](docs/surveys/development-survey.md)
- [Open decisions and roadmap](docs/08-open-decisions-and-roadmap.md)

## Backend foundation status

The foundational backend direction has been established: PHP 8+, an independently maintained Interexa-owned fork of JamilX, and preservation/evolution of the inherited JamilX architecture. A source-level review of the `Jx-with-webSocket` branch supports its suitability as the starting foundation. Backend foundation selection is considered passed; detailed implementation decisions, compatibility choices, security review, and runtime verification remain open. The WebSocket component in that branch is currently a scaffold, not a working server.

See [System Architecture Principles](docs/02-system-architecture.md) and [Open Decisions and Roadmap](docs/08-open-decisions-and-roadmap.md) for the assessment and remaining work.

## Status

This repository is the foundational research and product-specification repository. Survey decisions are progressively incorporated into these documents. Unanswered questions, proposed designs, assumptions, and confirmed decisions must remain distinguishable.

**Survey continuation:** Question 21 is pending. The survey is paused; resume at Q21 only when the user explicitly requests it.


## Frontend foundation status

The frontend foundation has been selected:

- Progressive multi-platform: responsive web first, then PWA and native applications as justified.
- Modular hybrid rendering.
- React + React Router + Vite.
- TypeScript.
- Hybrid styling: Tailwind CSS, CSS Modules, and native CSS.
- Shared design system with module-owned components.
- Hybrid state management.
- Hybrid API communication: REST, WebSocket, and justified specialized protocols.

Detailed frontend engineering decisions remain open. See [System Architecture Principles](docs/02-system-architecture.md) and [Open Decisions and Roadmap](docs/08-open-decisions-and-roadmap.md).


## Infrastructure direction

Initial infrastructure decisions have been recorded:

- **Database:** MySQL / MariaDB.
- **Cache:** hybrid; Redis supplements the database when available and needed.
- **Search:** hybrid; database search plus dedicated retrieval infrastructure when justified.
- **Background jobs:** hybrid queue strategy, subject to hosting capabilities.
- **Files/media:** local server storage initially.
- **Real-time:** HTTP polling first; independent native PHP WebSocket process only when necessary.
- **Identity/security:** native Interexa identity with optional external identity providers.
- **Hosting:** shared hosting initially.
- **Monitoring/backups:** basic application error logs and database backups with manual management.
- **Testing:** manual testing initially.

The initial deployment must remain workable on shared hosting without assuming Redis, persistent workers, custom daemons, or WebSocket support. Detailed implementation specifications remain open. See [System Architecture Principles](docs/02-system-architecture.md) and [Open Decisions and Development Roadmap](docs/08-open-decisions-and-roadmap.md).

### Backend engineering decisions

The detailed backend specification has confirmed PHP 8.2; MySQL (minimum version pending shared-hosting compatibility checks); MySQLi for inherited JamilX components using `$Jx_db` and PDO for new Interexa upgrades; one primary database with module-owned tables; a PHP migration runner with version-controlled SQL migrations; transactions for related database changes; an independent Interexa naming standard with module-specific table prefixes; and hybrid identifiers (internal auto-increment IDs plus public UUID/ULID identifiers).

These are architectural decisions, not evidence that hosting compatibility or implementation has already been verified. The exact MySQL minimum version, public identifier format, and detailed schema conventions remain open.

## Backend database engineering checkpoint

The detailed backend specification has confirmed PHP 8.2, MySQL, one primary database with module-owned tables, a PHP migration runner with version-controlled SQL migrations, and hybrid database access (inherited MySQLi via `$Jx_db`; PDO for new Interexa upgrades).

Additional decisions: internal auto-increment IDs with public UUID v7 identifiers; hybrid foreign-key enforcement; shared primary connection by default; reuse of the existing JamilX configuration system; detailed database diagnostics for development/debugging without exposing sensitive internals to ordinary public users in production; and transient-failure retries combined with graceful degradation.

The minimum MySQL version and detailed operational policies remain open pending hosting compatibility checks and engineering specification.

### Database backup policy

The selected initial policy is **manual backups**: an authorized administrator initiates database backups when needed. Automated scheduled backups, point-in-time recovery, off-site replication, and automated restoration testing are not currently included. The operational procedure, access controls, retention, storage location, and restoration verification remain to be specified.
