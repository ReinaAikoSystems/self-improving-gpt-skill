---
name: self-improving-gpt
description: "Capture GPT/Codex learnings, errors, and missing capabilities into structured logs for continuous improvement. Use when commands fail, user corrections arrive, better approaches are discovered, external APIs/tools fail, or recurring patterns should be promoted into durable agent instructions."
---

# Self-Improving GPT

Record failures and new knowledge in `.learnings/`, then promote stable patterns to durable guidance files.

## Quick Reference

| Situation | Action |
|-----------|--------|
| Tool/command fails | Append to `.learnings/ERRORS.md` |
| User corrects the agent | Append to `.learnings/LEARNINGS.md` (`correction`) |
| Capability is missing | Append to `.learnings/FEATURE_REQUESTS.md` |
| Better repeatable pattern found | Append to `.learnings/LEARNINGS.md` (`best_practice`) |
| Recurring issue appears again | Link with `See Also`, increment recurrence metadata |
| Pattern is broadly useful | Promote concise rule to `AGENTS.md`, `TOOLS.md`, or `SOUL.md` |

## Setup

1. Create learnings folder:
   ```bash
   mkdir -p .learnings
   ```
2. Create files (or copy from `assets/`):
   - `.learnings/LEARNINGS.md`
   - `.learnings/ERRORS.md`
   - `.learnings/FEATURE_REQUESTS.md`
3. Optional reminder hooks: see `references/hooks-setup.md`.

## Logging Templates

### Learning

```markdown
## [LRN-YYYYMMDD-XXX] correction|knowledge_gap|best_practice|insight

**Logged**: ISO-8601 timestamp
**Priority**: low|medium|high|critical
**Status**: pending
**Area**: frontend|backend|infra|tests|docs|config

### Summary
One-line learning

### Details
What happened, what was wrong, and what is correct

### Suggested Action
Concrete prevention or fix

### Metadata
- Source: user_feedback|error|conversation|simplify-and-harden
- Related Files: path/to/file
- Tags: tag1, tag2
- See Also: LRN-YYYYMMDD-XXX
- Pattern-Key: optional.stable.key
- Recurrence-Count: 1
- First-Seen: YYYY-MM-DD
- Last-Seen: YYYY-MM-DD

---
```

### Error

```markdown
## [ERR-YYYYMMDD-XXX] command_or_tool

**Logged**: ISO-8601 timestamp
**Priority**: high
**Status**: pending
**Area**: frontend|backend|infra|tests|docs|config

### Summary
Brief failure description

### Error
~~~text
Exact stderr/output snippet
~~~

### Context
- Command/tool invoked
- Inputs/parameters
- Environment details

### Suggested Fix
Likely remediation

### Metadata
- Reproducible: yes|no|unknown
- Related Files: path/to/file
- See Also: ERR-YYYYMMDD-XXX

---
```

### Feature Request

```markdown
## [FEAT-YYYYMMDD-XXX] capability_name

**Logged**: ISO-8601 timestamp
**Priority**: medium
**Status**: pending
**Area**: frontend|backend|infra|tests|docs|config

### Requested Capability
What is missing

### User Context
Why it matters

### Complexity Estimate
simple|medium|complex

### Suggested Implementation
How to add it

### Metadata
- Frequency: first_time|recurring
- Related Features: existing_feature

---
```

## Promotion Rules

Promote recurring and proven patterns when all are true:

- `Recurrence-Count >= 3`
- Seen in at least 2 distinct tasks
- Recurred within a 30-day window

Promotion targets:

- `AGENTS.md` for workflow guardrails
- `TOOLS.md` for tool-specific gotchas
- `SOUL.md` for behavior/communication defaults

Write promotions as short prevention rules, not incident narratives.

## Recurrence Workflow

1. Search `.learnings/` for existing related entries.
2. If found, link with `See Also`, increment recurrence fields.
3. If not found, create a new entry with a stable `Pattern-Key`.
4. If recurrence threshold is met, promote and set status to `promoted`.

## ID Format

`TYPE-YYYYMMDD-XXX`

- `TYPE`: `LRN`, `ERR`, `FEAT`
- `XXX`: sequential number or random 3-character suffix

## Optional Hook Integration

- `scripts/activator.sh`: low-token reminder after prompts.
- `scripts/error-detector.sh`: reminder when tool output likely contains an error.

Use setup instructions in `references/hooks-setup.md`.

## Skill Extraction

When a learning is verified, recurring, and broadly applicable, extract it:

```bash
./skills/self-improving-gpt/scripts/extract-skill.sh new-skill-name --dry-run
./skills/self-improving-gpt/scripts/extract-skill.sh new-skill-name
```

Then update the learning entry:

- `**Status**: promoted_to_skill`
- `**Skill-Path**: skills/new-skill-name`
