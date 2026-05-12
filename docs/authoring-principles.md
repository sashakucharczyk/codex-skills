# Authoring Principles

Good skills are narrow enough to trigger reliably and strong enough to change behavior when they do trigger.

## A Skill Should

- Solve a recurring workflow or judgment problem.
- Explain when to use it and when not to use it.
- State the desired sequence of actions.
- Include concrete output requirements when format matters.
- Make safety limits explicit.
- Keep private context out of the reusable artifact.

## A Skill Should Not

- Become a general personality file.
- Smuggle in one-off project context.
- Require broad hidden assumptions to work.
- Contain credentials, session state, private documents, or personal source data.
- Overlap heavily with another skill unless the failure mode is meaningfully different.

## Recommended Structure

Start with frontmatter:

```yaml
---
name: skill-name
description: Use when...
---
```

Then add:

```text
# Skill Name

## Purpose
## When To Use
## Workflow
## Output Shape
## Safety Rules
## Anti-Patterns
```

## Quality Bar

Before adding a skill, ask:

- Would a model know when to trigger this from the description alone?
- Does the workflow produce a different answer than generic prompting?
- Are the risky or irreversible actions clearly bounded?
- Can future maintainers tell what to update when the workflow changes?
