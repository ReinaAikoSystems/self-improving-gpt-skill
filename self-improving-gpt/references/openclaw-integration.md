# OpenClaw Integration (GPT Variant)

Install under `~/.openclaw/skills/self-improving-gpt` and keep learnings in:

- `~/.openclaw/workspace/.learnings/LEARNINGS.md`
- `~/.openclaw/workspace/.learnings/ERRORS.md`
- `~/.openclaw/workspace/.learnings/FEATURE_REQUESTS.md`

Promote stable patterns to:

- `AGENTS.md` for workflows
- `TOOLS.md` for tool guidance
- `SOUL.md` for behavior defaults

Optional hook install:

```bash
cp -r hooks/openclaw ~/.openclaw/hooks/self-improving-gpt
openclaw hooks enable self-improving-gpt
```