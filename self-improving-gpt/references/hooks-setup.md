# OpenClaw-Native Hook Setup

This skill is designed for OpenClaw first.

## Enable Bootstrap Reminder Hook

Install and enable the included OpenClaw hook:

```bash
cp -r hooks/openclaw ~/.openclaw/hooks/self-improving-gpt
openclaw hooks enable self-improving-gpt
```

The hook triggers on `agent:bootstrap` and injects a short reminder into context.

## Verify Hook Activation

```bash
openclaw hooks list
openclaw status
```

Expected behavior in new sessions:
- A virtual bootstrap note appears with self-improvement reminder text.

## Optional CLI Reminder Scripts

If your runtime supports command hooks, wire:
- `scripts/activator.sh` after prompt submit
- `scripts/error-detector.sh` after command/tool execution

`error-detector.sh` reads:
- `OPENCLAW_TOOL_OUTPUT` (preferred)
- `CODEX_TOOL_OUTPUT` (fallback)

## Troubleshooting

- If hook does not fire, restart gateway/session after enabling.
- Confirm hook files are present under `~/.openclaw/hooks/self-improving-gpt`.
- Confirm event metadata in `hooks/openclaw/HOOK.md` includes `agent:bootstrap`.
