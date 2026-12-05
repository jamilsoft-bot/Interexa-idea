# Interexa — System Architecture Principles

## Ecosystem placement

Interexa is a product within the Jamilsoft Technologies ecosystem, not an independent ecosystem. Jamilsoft Technologies provides the organizational, strategic, and portfolio-level direction. Interexa remains a distinct product with its own domain model, user experience, and modular implementation.

| Jamilsoft component | Relationship to Interexa |
|---|---|
| Jamilsoft Technologies | Parent company/technology ecosystem responsible for strategic direction and portfolio governance. |
| Jamilsoft Studio | Development and production environment that may be used to build and maintain Interexa. |
| JamilX | Separate PHP framework and potential technical extension/foundation where explicitly integrated; not the same product as Jamilsoft Studio. |
| Interexa | Intelligent discovery and connection platform within the Jamilsoft product portfolio. |

Interexa should integrate with relevant Jamilsoft products and shared services through explicit APIs and contracts. Preserve modular boundaries; ecosystem integration does not require a monolith.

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

## Architecture decisions still open

Technology stack, deployment topology, data stores, event infrastructure, search engine, model orchestration, API gateway, identity federation, JamilX service boundaries, external integration contracts, and service decomposition have not yet been finalized by the survey.
