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

## Interactions — pending survey decision

The next unanswered survey question concerns the breadth of Intern interactions. Options presented were:
- Basic social interactions: reactions, comments, shares, reposts, bookmarks.
- Social plus economic interactions: gifts, monetary rewards, tokens.
- Social plus productive interactions: opportunities, resources, mentorship, collaboration, project participation.
- Fully expressive interactions: all of the above plus custom interaction types initiated by users and entities.

**Question 13 is pending.** Do not record any option as selected until the user answers.
