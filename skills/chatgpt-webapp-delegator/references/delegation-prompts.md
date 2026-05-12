# Delegation Prompt Patterns

Use these patterns when sending work from Codex to ChatGPT WebApp. Keep prompts scoped and avoid pasting unnecessary private context.

## Initial Delegation Prompt

```text
You are helping as a delegated reasoning/research partner. I will give you a bounded task and the relevant context. Do not assume access to anything I have not pasted here.

Task:
[State the exact task.]

Desired output:
[State format, length, tone, and decision/use case.]

Relevant context:
[Paste only necessary excerpts, facts, constraints, and user preferences.]

Evaluation bar:
[Define what a good answer must do.]

Known unknowns:
[List gaps, uncertainty, or source limits.]

Please:
- Answer the task directly.
- Separate facts, assumptions, and recommendations.
- Flag unsupported claims or places where more evidence is needed.
- Ask clarifying questions only if they are blocking.
- Do not invent context beyond what is provided.
```

## Iteration Prompt

```text
Review your previous answer against these constraints:
[List missed constraints, local facts, or quality issues.]

Revise the answer so it:
- Corrects unsupported or overbroad claims.
- Preserves the user's requested tone and output shape.
- Uses the supplied evidence more tightly.
- Identifies any remaining uncertainty.
```

## Critique Prompt

```text
Act as a skeptical reviewer of the draft below. Identify the strongest points, weakest points, missing evidence, hidden assumptions, and any places where the wording overclaims.

Draft:
[Paste draft.]

Context and goal:
[Paste only what is needed to evaluate the draft.]
```

## Deep Research Prompt

```text
Use Deep Research for this task if available.

Research question:
[State question.]

Scope:
[State geography, time period, companies, sources, or exclusions.]

Output:
[State desired structure.]

Quality requirements:
- Cite sources for important factual claims.
- Distinguish direct evidence from inference.
- Highlight contradictions or weak evidence.
- Prioritize recent sources where recency matters.
```

## Agent Prompt

```text
Use Agent mode for this task if available and appropriate.

Goal:
[State desired end state.]

Allowed actions:
[List permitted browsing/app actions.]

Do not:
[List prohibited actions, such as sending messages, purchases, account changes, or downloads.]

Stop and ask before:
[List escalation points.]

Return:
[State the exact summary, artifacts, or findings Codex needs.]
```
