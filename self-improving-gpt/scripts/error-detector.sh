#!/bin/bash
# Detect likely command/tool failures and nudge logging.

set -e

# Native runtime outputs: prefer OpenClaw, fallback to Codex-style naming.
OUTPUT="${OPENCLAW_TOOL_OUTPUT:-${CODEX_TOOL_OUTPUT:-}}"

ERROR_PATTERNS=(
  "error:"
  "Error:"
  "ERROR:"
  "failed"
  "FAILED"
  "command not found"
  "No such file"
  "Permission denied"
  "fatal:"
  "Exception"
  "Traceback"
  "SyntaxError"
  "TypeError"
  "exit code"
  "non-zero"
)

contains_error=false
for pattern in "${ERROR_PATTERNS[@]}"; do
  if [[ "$OUTPUT" == *"$pattern"* ]]; then
    contains_error=true
    break
  fi
done

if [ "$contains_error" = true ]; then
  cat << 'EOF'
<error-detected>
Tool output looks like a failure. Log to .learnings/ERRORS.md when useful for future prevention.
Use ID format: [ERR-YYYYMMDD-XXX]
</error-detected>
EOF
fi
