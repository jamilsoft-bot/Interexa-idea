# Interexa — Intelligence and Personal Context

## Core intelligence objective

Understand actionable interests and user context. The system should reason about interests, intentions, goals, existing capabilities, capability gaps, constraints, possible pathways, actions, and outcomes.

## Verified Personal Context

The intended personal context model is a structured third-person representation about a user. The user supplies relevant information and verifies it. The system reasons with user-confirmed information while permitted behavioral evidence may be used internally. Observed behavior must not automatically become verified personal truth. Users must be able to correct the model.

Potential context dimensions:
- Interests and intentions.
- Goals and priorities.
- Knowledge and skills/capabilities.
- Capability gaps.
- Preferences and constraints.
- Social, local, technical, economic, geographic, and temporal context.
- Progress and outcomes.
- Verified facts.
- Relevant behavioral evidence.
- Changing priorities.

## Evidence classes

Interexa should distinguish:
1. Explicit information.
2. User-confirmed or verified information.
3. Observed activity.
4. Inferred information.
5. Reasoned conclusions.
6. Rankings.
7. Recommendations.

Example:
- Observed: a user spent three hours learning Python.
- Observed: the user completed four Python courses.
- Observed: the user repeatedly searches for Python jobs.
- Verified: the user explicitly states a goal of becoming a Python developer.
- Reasoned conclusion: Python development may deserve higher discovery priority.

The system must not infer that the user is an expert merely from activity.

## Goals and pathways

Multiple simultaneous goals should be supported. The system should understand goal relationships, priorities, conflicts, progress, and changing constraints.

Conceptual pathway:

**Interests → Intentions → Goals → Required capabilities → Capability gaps → Possible pathways → Actions → Outcomes → Feedback → Learning/recalibration**

The system should continually reason about useful next actions rather than only showing static recommendations.

## Continuous learning

Potential feedback signals include acceptance, rejection, strong rejection, ignored recommendations, changed decisions, saves, repeated engagement, reports, completion, abandonment, and other permitted evidence.

A single rejection is not conclusive proof of a preference. Patterns, context, and evidence matter.

Learning priority:
- Explicit correction: immediate.
- Explicit preference: strong.
- Behavioral evidence: gradual.

Recommendation confidence should be represented internally. Useful confidence information may be exposed where appropriate. First inferences must not be treated as certain.

## Observed activity

Permitted signals may include money or time spent, content consumed, scrolling, searches, interactions, saves, purchases, learning activity, project activity, participation, abandonment, and repeated engagement. These are evidence signals, not automatically verified truths.

## Ranking and suitability

Interexa should distinguish global quality/trust/reputation from contextual suitability. An entity can be globally high quality but poorly suited to one user; another can have a lower global score but be highly suitable in a particular context.

Contextual suitability may consider:
- User context and goals.
- Constraints and availability.
- Interest graph and capability graph.
- Opportunity or entity context.
- Global quality and trust as separate evidence.

## Adaptive agentic behavior

The established direction is an adaptive agentic ecosystem. Interexa should eventually pursue user goals within user-defined boundaries and risk controls.

Conceptual example — finding suitable NGO opportunities:

May be allowed without individual approval:
- Search.
- Compare.
- Learn.
- Recommend.
- Save.
- Prepare applications.

Requires approval:
- Send an application.
- Contact a person.
- Spend money.
- Share sensitive information.
- Commit the user to an organization.

The user should define permissions. Autonomy must be bounded by risk assessment, auditability, and reversibility wherever possible.
