# Installation

Codex discovers local skills from the Codex skills directory.

On Windows, that is usually:

```text
C:\Users\<you>\.codex\skills
```

If `CODEX_HOME` is set, skills should go under:

```text
%CODEX_HOME%\skills
```

## Install from This Repository

Clone the repository:

```powershell
git clone https://github.com/sashakucharczyk/codex-skills.git
cd codex-skills
```

Install a single skill:

```powershell
.\scripts\install-skill.ps1 assumptions
```

If the skill already exists locally and you want to replace it:

```powershell
.\scripts\install-skill.ps1 assumptions -Overwrite
```

## Manual Install

Copy the skill folder into your Codex skills directory:

```powershell
Copy-Item -Recurse .\skills\assumptions "$env:USERPROFILE\.codex\skills\"
```

Restarting Codex may be required before newly installed skills appear in the available skill list.

## Expected Skill Shape

Each skill should include:

```text
skills/<skill-name>/
|-- SKILL.md
`-- agents/
    `-- openai.yaml
```

Supporting examples, prompt patterns, or references can live under:

```text
skills/<skill-name>/references/
```
