# Interexa — Content, Entities, Interns, and Feeds

## Two complementary structures

The existing content/entity architecture remains in place. The newly introduced **Intern** publishing system does not replace it.

- **Content/entity architecture:** represents what exists within Interexa.
- **Intern:** represents how users and entities publish, communicate, present activities, and initiate interactions around those things.

These structures coexist and should be linked without being collapsed into one another.

## Content and entity categories

The established conceptual categories include:

- **People:** users, experts, mentors, developers, researchers.
- **Knowledge:** articles, books, videos, courses, research, documentation.
- **Communities:** groups, forums, organizations, clubs, networks.
- **Projects:** individual or collaborative projects.
- **Products:** physical or digital products.
- **Services:** professional or commercial services.
- **Events:** conferences, workshops, competitions.
- **Opportunities:** jobs, grants, scholarships, partnerships, volunteering, and related opportunities.

This catalogue is an established conceptual arrangement; detailed entity schemas and category governance remain to be designed.

## Intern publishing system

An **Intern** is a publishable object, comparable at the surface to a social status or tweet, but intended to support richer expression and meaningful outcomes.

An Intern may receive:
- Reactions.
- Rewards.
- Opportunities.
- Resources.
- Other useful contributions or responses from users and entities.

Users and entities should be able to initiate these actions from their own dashboards, rather than only responding through a narrow interaction control attached to the Intern.

### Intern formats mentioned so far

- Text.
- Video.
- Live streaming.
- Image.
- Audio.
- Project.
- Course.

The user specified “project, course (entities only)” in the format discussion. The exact interpretation and publishing permissions for project/course Interns need clarification in a later survey question; do not silently generalize it.

The list is open-ended (“etc.”). Detailed format-specific validation, lifecycle, moderation, editing, and visibility rules remain open.

## Intern identity and associations

**Q10 decision: Hybrid architecture.**

Every Intern is an independent, identifiable content object with its own author, interactions, and lifecycle. It can also associate with multiple existing entities, interests, projects, communities, opportunities, and other relevant objects.

Illustrative representation:

```
Intern #1024
├── Author: User A
├── Associated Entities: Project X, Community Y, Organization Z
├── Interest Connections: Software Development, AI
├── Interactions: Reactions, Rewards, Resources, Opportunities
└── Distribution: Interest Feed, Community Feed, User Discovery
```

Permanent identifiers and traceable history are recommended architectural implications, not yet separately confirmed lifecycle requirements.

## Directional user/entity connections

The feed model must represent both directions:

- **Interested in you:** people/entities interested in or connected to the profile.
- **You're interested in:** people/entities the profile is interested in or connected to.

Example: a profile may show 100 interested in it and 200 it is interested in. These are relationship counts, not counts of semantic topic interests. Final labels and relationship semantics remain open.

## Intelligent feed distribution

**Q11 decision: D — Fully intelligent distribution.**

Interexa should dynamically determine how an Intern is distributed to each user or entity. The same Intern may be relevant to different audiences for different reasons.

Potential distribution signals:
- Semantic interests and goals.
- Skills, capabilities, and development needs.
- Connections and followed users/entities.
- Community membership.
- Location and context.
- Content quality, trust, freshness, and engagement quality.
- Intern purpose and relevance.

The algorithm should optimize relevance rather than rely solely on chronology or popularity.

## Author-controlled audience boundaries

**Q12 decision: C + D combined.**

Authors define audience/privacy boundaries. Interexa intelligently recommends suitable audiences and optimizes distribution only within those approved boundaries.

Audience options discussed:
- Public.
- Connections.
- Communities.
- Selected users/entities.
- Private (author only).

The system may recommend the best audience and distribution settings based on Intern content and purpose, but must not exceed the author's approved boundaries.

## Intern interactions

**Q13 decision: A + B + C combined.**

The confirmed interaction scope includes:
- **Social:** reactions, comments, shares, reposts, bookmarks.
- **Economic:** gifts, monetary rewards, tokens.
- **Productive:** opportunities, resources, mentorship, collaboration, project participation.

The user selected the combined scope of A, B and C. Option D's additional provision for custom interaction types was not selected. This does not prevent specific additional interaction types from being considered through later decisions.

### Intelligent interaction initiation and participation

**Q14 decision: D — Intelligent participation.**

Interexa identifies potentially useful contributors and may invite relevant people/entities to participate. Users can also independently initiate permitted interactions.

Participation must respect:
- The Intern author's audience and privacy boundaries.
- The permissions and eligibility of the invited or initiating user/entity.
- Any applicable contribution or interaction restrictions.

Intelligent discovery and invitations do not authorize Interexa to bypass audience settings or grant access that would otherwise be unavailable.

### Adaptive contribution structure

**Q15 decision: D — Adaptive contribution structure.**

Interexa determines the appropriate contribution structure based on the purpose and nature of the Intern:
- Simple discussions and responses can remain informal.
- Projects, collaborations, and other suitable activities can use structured workflows.

Not every interaction should become a formal task or commitment. Exact triggers, workflow templates, milestones, deliverables, progress tracking, and completion criteria remain open for later specification.

### Contribution structure governance

**Q16 decision: C — Joint agreement.**

Authors and contributors jointly agree on the structure of a contribution and any changes to it. Interexa may facilitate the process, but the structure is based on agreement between the participating parties.

### Disagreement authority

**Q17 decision: A — Author decides.**

When the author and contributors disagree about contribution requirements, deadlines, or changes, the Intern author has final decision-making authority over the contribution structure.

The detailed boundaries of this authority remain open, including how participant withdrawal, existing commitments, disputes, and platform-level protections are handled. The author-decision rule should not be interpreted as automatically overriding other platform rules or applicable rights.


### Contributor withdrawal

**Q18 decision: B — Conditional withdrawal.**

A contributor may withdraw from a contribution, but existing commitments must first be resolved. The exact resolution process remains open; it may need to account for outstanding deliverables, agreed responsibilities, handover, deadlines, and any mutually accepted changes. Do not interpret this decision as requiring a contributor to remain indefinitely or as allowing commitments to be ignored.


### Author inactivity or abandonment

**Q19 decision: B — Contributors take control, with voting required.**

If an author becomes inactive or abandons a collaborative Intern, active contributors may collectively assume control, but a vote is required. The following voting and governance details are not yet decided:
- Who qualifies as an active contributor and voter.
- Whether a quorum is required and how it is calculated.
- The voting threshold and treatment of abstentions or ties.
- The voting period and how participants are notified.
- What authority transfers to contributors after a successful vote.
- How inactivity or abandonment is established and challenged.
### Voting eligibility for contributor control

**Q20 decision: A — All contributors.**

All contributors are eligible to vote on whether contributors should assume control of an abandoned Intern, regardless of whether they are currently active. Eligibility is therefore based on having contributed, not on current participation status.

The precise definition of a qualifying contributor and the remaining voting rules—including quorum, approval threshold, voting period, and authority transferred—remain open.
