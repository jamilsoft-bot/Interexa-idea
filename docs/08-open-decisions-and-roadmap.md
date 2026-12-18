# Interexa — Open Decisions and Development Roadmap

This document prevents unresolved matters from being mistaken for established requirements.

## Current survey position

- Q6–Q20 have recorded decisions.
- Q13 selected the combined social, economic, and productive interaction scope (A+B+C); custom interaction types from option D were not selected.
- Q14 selected intelligent participation (D): Interexa may identify and invite useful contributors, while users can independently initiate permitted interactions, subject to privacy and permissions.
- Q15 selected adaptive contribution structure (D): Interexa chooses an appropriate level of structure based on Intern purpose; informal interactions remain informal while suitable projects/collaborations can use structured workflows.
- Q16 selected joint agreement (C): authors and contributors jointly agree on contribution structure and changes; Interexa may facilitate.
- Q17 selected author decision authority (A): when participants disagree about contribution requirements, deadlines, or changes, the Intern author has final decision-making authority over the contribution structure.
- Q18 selected conditional withdrawal (B): contributors may withdraw, but existing commitments must first be resolved.\n- Q19 selected contributor takeover of an abandoned Intern, subject to a required vote (B).\n- Q20 selected all contributors as eligible voters, regardless of current activity (A). The qualifying-contributor definition, quorum, threshold, timing, and scope of transferred authority remain open.\n- Survey status: paused. Q21 has been presented but not answered; resume there when the user returns to the survey.

## Survey checkpoint — 2026-12-18

The survey is paused after Q20. Q21 has been presented but remains unanswered. No Q21 option is selected. Resume from Q21 when explicitly requested.

## Known open product decisions

### Interns and publishing
- Exact meaning of the “project, course (entities only)” format note.
- Detailed Intern editing, deletion, archiving, expiry, versioning, and moderation lifecycle.
- Detailed interaction mechanics, contribution workflows, invitation/acceptance rules, progress tracking, initiation permissions, and participation eligibility.
- Triggers and templates for structured contributions; milestones, deliverables, progress tracking, and completion criteria.
- Boundaries of author decision authority, dispute handling, and platform-level protections.\n- How existing commitments are identified and resolved before contributor withdrawal, including deliverables, handover, deadlines, and renegotiation.\n- How author inactivity/abandonment is established and challenged.\n- Precise definition of a qualifying contributor for voting (all contributors are eligible regardless of current activity).\n- Quorum, threshold, abstentions/ties, voting period, notification, and authority transfer when contributors seek control of an abandoned Intern.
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
- Programming languages, frameworks, databases, storage, search, queues/events, hosting, and deployment.
- Exact JamilX API/service boundaries and whether/how Interexa will consume Jamilsoft shared services.
- Product-to-product integration contracts and portfolio-wide identity, billing, notification, and data-sharing boundaries.
- Authentication, authorization, multi-tenant/entity permissions.
- External data sources and integration policy.
- Observability, backup, disaster recovery, and scaling model.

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
