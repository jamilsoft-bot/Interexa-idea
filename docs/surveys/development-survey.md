# Interexa — Initial Development Survey

**Status:** Paused — checkpoint saved  
**Checkpoint baseline:** 2026-11-30  
**Continuation updated:** 2026-12-18  
**Current position:** Question 21 — not yet answered

This document consolidates the original survey checkpoint and the decisions made during its continuation. It is the working record for product discovery and architecture.

## Survey operating rules

- Continue from the current question; do not restart.
- Ask one major question at a time.
- Do not reduce the intended product to an MVP unless the user explicitly changes that decision.
- Preserve user terminology, including **Intern**.
- Distinguish confirmed decisions, proposals, recommendations, and unresolved matters.
- Use answers to progressively construct the full product specification and architecture.

## Foundational product direction

### Positioning
- Product: Interexa.
- Tagline: “Where Interests Become Connections.”
- Vision: An intelligent platform that connects people, knowledge, entities, and opportunities through actionable interests.
- Interexa is a Jamilsoft Technologies platform/product, not an independent platform or ecosystem.
- It retains a distinct product identity, domain model, UX, and modular implementation while remaining part of the Jamilsoft portfolio.

### Jamilsoft Technologies relationship
Interexa is part of the Jamilsoft Technologies product portfolio. Jamilsoft Technologies provides strategic direction and portfolio governance. Jamilsoft Studio is a development/production environment. JamilX is the origin of the independently maintained Interexa Framework fork; Interexa will not automatically consume upstream JamilX updates.

Relevant Jamilsoft products and shared services may integrate through explicit APIs and contracts. Preserve modular boundaries and avoid a forced monolith.

### Confirmed technology direction — 2026-12-18

The user established these decisions during a separate technology-stack discussion:

- **Backend language/runtime:** PHP 8+.
- **Framework origin:** fork JamilX as the starting point for the Interexa backend framework.
- **Ownership:** the fork becomes an independently maintained, Interexa-owned codebase.
- **Framework identity:** retain inherited JamilX naming/internal structures temporarily where practical, then transition gradually to **Interexa Framework**.
- **Framework scope:** exclusively for Interexa; it is not intended to remain a general-purpose framework or support unrelated applications.
- **Upstream relationship:** no automatic JamilX updates. Interexa owns framework development, maintenance, security fixes, compatibility decisions, versioning, documentation, and releases. Any selective future reuse of upstream code requires an explicit decision.

PHP 8+ is the confirmed runtime baseline; the minimum supported PHP 8.x release and compatibility matrix remain open. These decisions do not determine the frontend stack, database, API style, framework internals, specialized service technologies, or deployment topology.

### Development lifecycle
Foundation → full platform development → internal integration → content/data population → intelligence development → functional maturation → quality/security audit → public launch.

### Core idea
Interexa is an interest-driven intelligent discovery and connection system, not primarily another social network, marketplace, or directory.

The system asks: given what a user is interested in and trying to achieve, what relevant things exist, what constraints apply, what capabilities are missing, and what useful actions/connections can help the user progress?

## Baseline decisions

### Actionable-interest understanding
Connect interests to intentions, goals, capabilities, capability gaps, pathways, actions, outcomes, feedback, and recalibration.

### Constraint-aware intelligence
Consider social, local, technical, economic, geographic, temporal, and global constraints.

### Verified Personal Context
Maintain a structured third-person representation. The user supplies and verifies information. Use verified/user-confirmed information for reasoning; permitted behavioral evidence may be considered internally but is not automatically verified truth. The user can correct the system.

Context may include interests, intentions, goals, knowledge, skills, capability gaps, preferences, constraints, context, progress, verified facts, behavioral evidence, and changing priorities.

### Evidence distinctions
Keep explicit information, user-confirmed/verified information, observed activity, inference, reasoned conclusions, rankings, and recommendations distinguishable.

### Ranking and suitability
Use multidimensional ranking for users, organizations/entities, content, products/services, and opportunities. Separate global quality/trust/reputation from contextual suitability.

### User ranking
Initial labels: Novice, Beginner, Professional, Veteran. Rank reflects domain experience/maturity, not account age or popularity.

### Organization/entity trust
Initial levels: 0 Unverified; 1 Registered; 2 Verified; 3 Trusted; 4 Established; 5 Distinguished. Verified means defined claims passed verification, not a guarantee of quality.

### Content quality
A 0–100 score was initially envisioned. Potential dimensions include accuracy, relevance, completeness, originality, evidence, author credibility, freshness, user evaluations, reports, corrections, engagement quality, external consistency, and usefulness.

### Product/service quality and trust
Potential dimensions include authenticity, quality, reliability, provider credibility, customer experience, reviews, complaints, fulfillment, value, availability, consistency, warranty/support, external evidence, and legitimate purchase/usage history.

### Fraud/scam safety
Separate statuses from ordinary quality: No Significant Reports, Under Review, Reported, High Risk, Confirmed Fraud, Blocked. Distinguish allegations from verified fraud.

### Opportunity ranking
Opportunity types include jobs, scholarships, grants, funding, volunteering, competitions, fellowships, events, partnerships, projects, contracts, training, and internships. Potential ranking dimensions include authenticity, eligibility, historical success, fulfillment, organization credibility, participant outcomes, compensation reliability, transparency, deadlines, reports, geography, and availability.

### Goal/pathway intelligence
Support multiple simultaneous goals and understand relationships, priorities, conflicts, progress, and changing constraints. Pathway: interests → intentions → goals → required capabilities → gaps → pathways → actions → outcomes → feedback → recalibration.

### Continuous learning and confidence
Learn from acceptance, rejection, ignored recommendations, changed decisions, saves, repeated engagement, reports, completion, abandonment, and other permitted signals. A single rejection is not conclusive. Explicit correction is immediate, explicit preference is strong, behavioral evidence is gradual. Represent recommendation uncertainty internally.

### Observed activity
Permitted signals may include time/money spent, content consumed, scrolling, searches, interactions, saves, purchases, learning, project activity, participation, abandonment, and repeated engagement. These are signals, not verified personal truths.

### Adaptive agentic autonomy
Direction: adaptive agentic ecosystem. Search, compare, learn, recommend, save, and prepare applications may be allowed without individual approval. Sending applications, contacting people, spending money, sharing sensitive information, or committing the user to an organization require approval. Permissions, risk assessment, auditability, and reversibility bound autonomy.

## Continuation questions and decisions

### Q6 — What is an Interest?
**Selected: C — Hybrid.**

Interests are human-readable at the surface and internally represented as structured semantic entities with relationships, ontology, evidence, and context.

### Q7 — How should the Interest Graph be organized?
**Selected: C — Hybrid hierarchy + semantic graph.**

Taxonomy organizes concepts into broad categories/subcategories. The semantic graph adds typed relationships across categories. A concept may have a primary category and many cross-domain relationships.

### Q8 — Who controls the Interest Ontology?
**Selected: D — Hybrid intelligent governance.**

AI discovers/proposes concepts and relationships and detects duplicates/contradictions. Users introduce interests and corrections. Community contributes knowledge and assessments. Domain experts validate specialized/sensitive classifications. Administrators oversee governance and policy. Automated controls monitor quality and manipulation.

A proposal is not a validation. Preserve provenance, evidence, validation status, and revision history.

### Q9 — How expressive are graph relationships?
**Selected: D — Fully expressive relationship intelligence.**

Relationships may be typed, directional, weighted, contextual, temporal, conditional, evidence-backed, confidence-scored, and multidimensional. The system may discover new relationship types subject to ontology governance.

### Additional requirements recorded during Q9 discussion

#### Intern publishing
A user can publish an **Intern**, comparable to a social status or tweet but richer. An Intern can receive reactions, rewards, opportunities, resources, and other contributions from users/entities. Users/entities can initiate those actions from their own dashboards.

Formats mentioned: text, video, live streaming, image, audio, project, course (the user specified “project, course (entities only)”—the exact interpretation remains to be clarified), and others.

#### Three-wallet system
All three wallet types are shareable/transferrable between eligible users/entities:
1. **Money:** can be deposited and withdrawn.
2. **Gifts:** circulate within Interexa; cannot be withdrawn as money.
3. **Tokens:** can be converted to cash.

Wallet balances, histories, permissions, and accounting remain distinct. Token issuance/acquisition, direct deposit, conversion rate, fees, wallet exchange, transaction rules, and compliance are unresolved.

#### Preserve the content/entity arrangement
Interns do not replace the existing content/entity architecture. Established categories include People, Knowledge, Communities, Projects, Products, Services, Events, and Opportunities.

Content/entity architecture represents what exists in Interexa. Interns represent how users/entities publish and initiate communication and interactions around those things.

### Q10 — Are Interns independent entities or publications of existing entities?
**Selected: C — Hybrid architecture.**

Each Intern is an independent, identifiable content object with its own author, interactions, and lifecycle. It can associate with multiple existing entities, interests, projects, communities, opportunities, and other objects.

### Q11 — How should Intern distribution work?
**Selected: D — Fully intelligent distribution.**

Interexa dynamically determines the best distribution for each Intern and each user/entity. Potential signals include topic interests, goals, capabilities, connection graph, community membership, location/context, quality/trust, freshness, engagement quality, and Intern purpose.

#### Directional connection counts
The feed/relationship model should express:
- **Interested in you:** users/entities interested in or connected to this user.
- **You're interested in:** users/entities this user is interested in or connected to.

These are relationship counts, not counts of semantic topic interests. Final labels and relationship semantics remain open.

### Q12 — Should authors control Intern distribution?
**Selected: C + D combined.**

Authors define audience/privacy boundaries, while Interexa intelligently recommends suitable audiences and optimizes distribution only within those approved boundaries.

Audience options discussed: Public, Connections, Communities, Selected users/entities, and Private (author only). The algorithm must never exceed the author's approved audience and privacy boundaries.

### Q13 — How should people interact with Interns?
**Selected: Everything in A, B and C combined.**

The confirmed interaction scope includes:
- **Social:** reactions, comments, shares, reposts, bookmarks.
- **Economic:** gifts, monetary rewards, tokens.
- **Productive:** opportunities, resources, mentorship, collaboration, project participation.

The user selected the combined scope of A, B and C. Option D's additional provision for custom interaction types was not selected. This does not prevent later consideration of specific additional interaction types through a separate decision.

### Q14 — Intern interaction initiation and participation
**Selected: D — Intelligent participation.**

Interexa identifies potentially useful contributors and may invite relevant people/entities to participate. Users can also independently initiate permitted interactions. Participation remains subject to privacy, audience boundaries, eligibility, and permission rules. Intelligent invitations do not override an author's audience settings or grant otherwise unavailable access.

### Q15 — How should contribution structure adapt to the Intern?
**Selected: D — Adaptive contribution structure.**

Interexa determines the appropriate contribution structure based on the purpose and nature of the Intern:
- Simple discussions and responses can remain informal.
- Projects, collaborations, and other suitable activities can use structured workflows.

Not every interaction should become a formal task or commitment. Exact triggers, workflow templates, milestones, deliverables, progress tracking, and completion criteria remain open.

### Q16 — Who determines the structure of a contribution?
**Selected: C — Joint agreement.**

Authors and contributors jointly agree on the structure of a contribution and any changes to it. Interexa may facilitate the process, but the structure is based on agreement between the participating parties.

### Q17 — What happens when participants disagree?
**Selected: A — Author decides.**

When the author and contributors disagree about contribution requirements, deadlines, or changes, the Intern author has final decision-making authority over the contribution structure.

The detailed boundaries of this authority—including participant withdrawal, existing commitments, disputes, and any applicable platform-level protections—remain to be specified. This decision records the selected authority model; it does not by itself define enforcement or override other platform rules.

### Q18 — Can contributors withdraw?
**Selected: B — Conditional withdrawal.**

A contributor may withdraw from a contribution, but existing commitments must first be resolved. The exact process for identifying, fulfilling, transferring, renegotiating, or otherwise resolving commitments remains to be specified.

### Q19 — What happens when an author abandons an Intern?
**Selected: B — Contributors take control, with voting required.**

If an author becomes inactive or abandons a collaborative Intern, active contributors may collectively assume control, but a vote is required. The voting electorate, eligibility, threshold, quorum, voting period, and scope of transferred authority remain undecided.

### Q20 — Who is eligible to vote on contributor control of an abandoned Intern?
**Selected: A — All contributors.**

Every contributor is eligible to vote, regardless of whether they are currently active. This establishes contribution history, rather than current activity, as the eligibility basis. The definition of a qualifying contributor and the remaining voting mechanics are still open.

## Backend foundation review — 2026-12-18

The separate backend technology discussion has passed its foundational selection stage. Review of JamilX `Jx-with-webSocket` supports using it as the starting foundation for the independently owned Interexa Framework.

Recorded assessment:
- Preserve and evolve JamilX's Service / Action / Container / Prototype conventions, Apps modularity, scripts extension boundary, and useful CLI/database/task foundations.
- Evolve the inherited HTTP router incrementally rather than replacing it wholesale.
- Keep WebSocket optional and independent from normal HTTP requests. The current branch contains a scaffold and implementation plan; it does not yet contain a working WebSocket server.
- Treat the Task Engine as a promising candidate requiring further reliability and persistence review.
- Treat Amelio as an existing integration candidate, not a mandatory Interexa dependency or a substitute for Interexa's own domain intelligence.
- The review is source-level, not a complete runtime or security audit.

Backend foundation selection is considered passed. This does not close detailed engineering decisions such as minimum PHP 8.x version, database, authentication/authorization, durable background execution, routing/module-loading improvements, API conventions, deployment, testing, and security verification. In particular, the reviewed branch documents PHP 8.1+ for its current Fiber-based Task Engine; this must be reconciled with the broader PHP 8+ baseline before adopting that component.

## Survey checkpoint — 2026-12-18

The survey is paused at Q21. Q20 is the latest answered question. Q21 has been presented but has not been answered; do not treat any option as selected. Resume from Q21 when the user explicitly returns to the survey. This checkpoint does not close or cancel the survey.

## Next survey areas

Continue one major question at a time. Areas to establish include:
- Intern interaction mechanics and contribution lifecycle.
- Interest Graph and taxonomy details.
- Goal/capability relationships.
- Entity model and relationship types.
- Content/data sources and external platforms.
- User-generated content and communities.
- Communication and collaboration.
- Commerce and transactions.
- Privacy and consent.
- Ranking formulas and anti-manipulation.
- Fraud/scam governance.
- Interexa Framework internals and PHP runtime requirements.
- Frontend architecture and technology.
- API and integration architecture.
- Data ingestion and provenance.
- Search, retrieval, recommendations, and feeds.
- Notifications and analytics.
- Security, testing, deployment, scaling.
- Monetization and public launch/maturation.

## Documentation governance

For every future decision:
- Record the question and exact selected answer.
- Separate confirmed decisions from assistant recommendations.
- Mark assumptions explicitly.
- Keep unresolved details in this document.
- Update affected domain documents when a decision changes.
- Preserve history through Git commits rather than silently overwriting the survey's decision history.

## Change log

- 2026-12-18: Confirmed PHP 8+ as the Interexa backend runtime baseline. The minimum supported PHP 8.x release remains open.
- 2026-12-18: Recorded the technology-stack direction: PHP backend; JamilX fork becomes an independently maintained Interexa-owned framework, gradually renamed to Interexa Framework and developed exclusively for Interexa. No automatic upstream JamilX updates.
- 2026-12-18: Saved checkpoint. Survey paused at Q21, which has been presented but not answered.
- 2026-12-18: Recorded Q20: all contributors are eligible to vote on assuming control of an abandoned Intern, regardless of current activity (A). The qualifying-contributor definition and remaining voting mechanics remain open. Advanced survey position to Q21.
- 2026-12-18: Recorded Q19: active contributors may collectively assume control of an abandoned Intern, with a vote required (B). Voting rules and transfer-of-authority details remain open. Advanced survey position to Q20.
- 2026-12-18: Recorded Q18: conditional withdrawal (B). Contributors may withdraw, but existing commitments must first be resolved. Advanced survey position to Q19.
- 2026-12-18: Recorded Q17: author decides when participants disagree about contribution requirements, deadlines, or changes (A). Advanced survey position to Q18.
- 2026-12-18: Recorded Q16: authors and contributors jointly agree on contribution structure and changes (C). Advanced survey position to Q17.
- 2026-12-18: Recorded Q15: adaptive contribution structure (D). Interexa selects an appropriate level of structure based on Intern purpose; informal interactions remain informal while suitable projects/collaborations can use structured workflows. Advanced survey position to Q16.
- 2026-12-18: Recorded Q14: intelligent participation (D), combining Interexa-discovered contributor invitations with independently initiated permitted interactions under privacy and permission rules. Advanced survey position to Q15.
- 2026-12-18: Recorded Q13: combined social, economic, and productive interactions (A+B+C). Custom interaction types from D were not selected. Advanced survey position to Q14.
- 2026-12-05: Updated Interexa's positioning: it is a Jamilsoft Technologies platform/product, not an independent platform or ecosystem. Clarified the relationship to Jamilsoft Studio and JamilX.
- 2026-11-30: Initial checkpoint established foundational product direction and intelligence/ranking/autonomy concepts.
- 2026-12-01: Recorded Q6–Q12 decisions, Intern publishing requirements, three-wallet requirement, directional connection-count concept, and Q13 as pending.


## Frontend technology discussion checkpoint — 2026-12-18

The separate frontend technology discussion has established these decisions:

- Platform: **D — Progressive multi-platform** (responsive web first, then PWA and native Android/iOS when justified).
- Rendering: **D — Modular hybrid** (server rendering where suitable and client-side modules for interactive experiences).
- UI library: **B — React**.
- Application tooling: **C — React Router + Vite**.
- Language: **B — TypeScript**.
- Styling: **D — Hybrid** (Tailwind CSS, CSS Modules, and native CSS).
- Component architecture: **C — Shared + modular** (shared design system plus module-owned specialized components).
- State management: **D — Hybrid state management** (local, shared, server/API, persistent preference, and real-time state separated by responsibility).
- API communication: **D — Hybrid API architecture** (REST for ordinary operations, WebSocket for real-time experiences, and other specialized protocols where justified).

Supporting libraries suggested during discussion, including Zustand and TanStack Query, remain candidates rather than individually confirmed choices.

This frontend foundation discussion is recorded separately from the product development survey. The product survey remains paused at **Q21**, which has been presented but not answered. Do not advance or alter the product survey position as a result of these frontend decisions.


## Infrastructure technology discussion checkpoint — 2026-12-18

The separate infrastructure discussion established these user-selected decisions:

- Primary database: **A — MySQL / MariaDB**.
- Cache and performance: **D — Hybrid** (Redis complements the relational database).
- Search and semantic retrieval: **D — Hybrid** (database-native/structured search plus dedicated search infrastructure when justified).
- Background jobs and queues: **D — Hybrid** (database/Redis-backed queues initially as hosting permits; dedicated broker only when justified).
- File and media storage: **A — Local server storage for now**.
- Real-time infrastructure: **D first, A when necessary** (HTTP polling initially; independent native PHP WebSocket process only when needed).
- Security and identity: **C — Hybrid** (native Interexa identity/security with optional external identity providers).
- Hosting and deployment: **A — Shared hosting**.
- Monitoring, backups and disaster recovery: **A — Basic** (application error logs and basic database backups with manual management).
- Testing and quality assurance: **A — Manual testing**.

Shared-hosting compatibility is an explicit initial constraint. Redis, persistent queue workers, dedicated brokers, custom daemons, and WebSocket processes must not be mandatory for initial operation. Detailed versions, service implementations, backup retention/restoration, security policies, and testing procedures remain open.

This infrastructure discussion is separate from the product development survey. The product survey remains paused at **Q21**, which has been presented but not answered. Do not advance or alter the product survey position as a result of these infrastructure decisions.

## Backend engineering specification checkpoint — 2026-12-18

The separate detailed backend engineering discussion has confirmed:

1. Minimum PHP version: **PHP 8.2**.
2. Database engine: **MySQL**; minimum version remains open pending shared-hosting compatibility checks.
3. Database access: **both MySQLi and PDO**. Retain MySQLi for inherited JamilX components using `$Jx_db`; use PDO for new Interexa upgrades.
4. Database organization: **one primary database with logically separated, module-owned tables**.
5. Schema management: **PHP migration runner with version-controlled SQL migrations**.
6. Transactions: **use transactions for operations involving multiple related database changes**, with appropriate exceptions for external side effects.
7. Naming: **independent Interexa database naming standard**.
8. Table prefixes: **module-specific prefixes**.
9. Identifiers: **hybrid internal auto-increment IDs plus public UUID/ULID identifiers**.

The exact minimum MySQL version, detailed naming grammar, UUID-versus-ULID public identifier choice, and further migration/transaction implementation rules remain open. Hosting compatibility must be checked before implementation relies on a specific MySQL release.

This engineering discussion is separate from the product development survey. The product survey remains paused at **Q21**, which has been presented but not answered. These backend decisions do not advance or alter that survey position.

## Backend engineering specification — database decisions

The separate detailed backend engineering discussion has confirmed these decisions:

1. **Minimum PHP version:** PHP 8.2.
2. **Database engine:** MySQL; minimum supported version remains open pending shared-hosting compatibility checks.
3. **Database access:** Preserve MySQLi for inherited JamilX components using `$Jx_db`; use PDO for new Interexa upgrades.
4. **Database organization:** One primary database with logically separated, module-owned tables.
5. **Schema management:** PHP migration runner with version-controlled SQL migrations.
6. **Transactions:** Transactions for operations involving multiple related database changes, with appropriate exceptions for external side effects.
7. **Naming:** Independent Interexa database naming standard.
8. **Table prefixes:** Module-specific prefixes.
9. **Identifiers:** Internal auto-increment IDs plus public UUID v7 identifiers.
10. **Relationships:** Hybrid foreign-key strategy — use MySQL foreign-key constraints where appropriate and application-level handling for special relationships, with PHP-side validation.
11. **Connections:** Shared primary connection by default; separate connections only when technically justified.
12. **Configuration:** Reuse the existing JamilX configuration system; extend it only for genuine Interexa requirements.
13. **Database errors:** Detailed diagnostics selected for development/debugging. Sensitive database details must not be exposed to ordinary public users in production.
14. **Database outages:** **C + D combined** — retry appropriate transient connection failures, fail safely when recovery is unsuccessful, and preserve database-independent functionality where possible. Do not blindly retry non-idempotent writes.

Open implementation details include minimum MySQL version, naming grammar, migration failure/locking policy, foreign-key exceptions and deletion rules, connection lifecycle, configuration extensions, diagnostic access controls, retry/backoff and idempotency, and graceful-degradation boundaries.

This backend engineering discussion is separate from the product development survey. The product survey remains paused at Q21; these decisions do not advance or alter that survey position.

## Backend engineering specification — database backup strategy

**Selected: A — Manual backups.** An authorized administrator initiates database backups when needed. Scheduled automatic backups, point-in-time recovery, off-site replication, and automated restoration testing were not selected. The backup procedure, authorized operators, storage location, retention, and restoration verification remain open implementation details.

This decision belongs to the separate backend engineering specification. It does not advance or alter the product development survey checkpoint at Q21.

