#!/bin/bash
# GPT/Codex self-improvement reminder hook.
# Keep output concise to minimize token overhead.

set -e

cat << 'EOF'
<self-improvement-reminder>
After finishing this task, check if durable knowledge emerged:
- Non-obvious fix discovered?
- Unexpected tool/API behavior clarified?
- User correction revealed a gap?
- Reusable best practice identified?

If yes, log to .learnings/ using self-improving-gpt format.
If recurring and broadly applicable, promote to AGENTS.md/TOOLS.md/SOUL.md.
</self-improvement-reminder>
EOF