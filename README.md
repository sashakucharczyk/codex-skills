# Codex Skills

Reusable Codex skills for making AI-assisted work more explicit, careful, and useful.

This repository is intentionally plain. Each skill lives in `skills/<skill-name>/` and can be copied into a local Codex skills directory. The structure is meant to stay easy to extend as new skills are added.

## Included Skills

| Skill | Purpose | Use when |
| --- | --- | --- |
| `assumptions` | Surfaces load-bearing assumptions before substantive analysis or recommendations. | Hidden assumptions could materially change the answer. |
| `ambiguity-preflight` | Detects material ambiguity before analysis, drafting, extraction, or synthesis begins. | Terms, scope, actors, acceptance criteria, or output intent could reasonably be interpreted more than one way. |
| `chatgpt-webapp-delegator` | Routes heavyweight reasoning or research work to ChatGPT WebApp through Chrome while Codex remains the orchestrator. | A second high-capability reasoning pass, Deep Research, Agent mode, or long-context synthesis would materially improve the result. |

## Repository Layout

```text
.
|-- skills/
|   |-- assumptions/
|   |-- ambiguity-preflight/
|   `-- chatgpt-webapp-delegator/
|-- docs/
|-- templates/
|-- registry.yaml
`-- scripts/
```

## Install a Skill

Clone the repo:

```powershell
git clone https://github.com/sashakucharczyk/codex-skills.git
cd codex-skills
```

Install one skill:

```powershell
.\scripts\install-skill.ps1 assumptions
```

Install over an existing local copy:

```powershell
.\scripts\install-skill.ps1 assumptions -Overwrite
```

Manual install also works: copy any folder under `skills/` into your local Codex skills directory, usually `C:\Users\<you>\.codex\skills\`.

More detail is in [docs/installation.md](docs/installation.md).

## Add a Future Skill

1. Create `skills/<skill-name>/SKILL.md`.
2. Add optional agent metadata under `skills/<skill-name>/agents/openai.yaml`.
3. Add supporting references under `skills/<skill-name>/references/` only when the main skill file would otherwise get too large.
4. Add the skill to `registry.yaml`.
5. Keep the trigger narrow enough that Codex knows when to use it and when to leave it alone.

Use [templates/SKILL.template.md](templates/SKILL.template.md) as a starting point.

## Design Principles

- Make the skill trigger specific.
- Keep the workflow bounded and auditable.
- State safety limits directly.
- Prefer short reusable patterns over broad philosophy.
- Avoid storing secrets, personal data, credentials, browser state, or private source material in a skill.

See [docs/authoring-principles.md](docs/authoring-principles.md) for the fuller bar.

## License

MIT. See [LICENSE](LICENSE).
