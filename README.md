# self-improving-gpt

Publish-ready skill package for GPT/Codex-style agents.

## Contents

- `self-improving-gpt/SKILL.md` (required)
- `self-improving-gpt/agents/openai.yaml` (OpenAI UI metadata)
- `self-improving-gpt/scripts/*` (optional helper scripts)
- `self-improving-gpt/references/*` (optional reference docs)
- `self-improving-gpt/assets/*` (templates/examples)
- `self-improving-gpt/hooks/*` (optional OpenClaw runtime integration)

## Submit to ChatGPT Skills (workspace sharing)

1. Open ChatGPT -> Skills -> New skill.
2. Upload the `self-improving-gpt` folder (or ZIP).
3. Open skill menu (`...`) -> Share.

## Submit to public catalog (AgentSkills)

1. Create a public GitHub repo with this folder structure.
2. Submit via https://www.agentskills.in/ (Submit Your Skills Repo) or CLI:
   - `skills submit-repo <owner>/<repo>`

## Notes

- Keep `.learnings/` runtime logs out of this repository.
- If you edit `SKILL.md`, keep frontmatter limited to `name` and `description`.