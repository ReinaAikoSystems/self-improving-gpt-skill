/**
 * Self-Improving GPT hook for OpenClaw bootstrap.
 */

import type { HookHandler } from 'openclaw/hooks';

const REMINDER_CONTENT = `## Self-Improvement Reminder

After finishing tasks, log useful learnings in \.learnings/.

- Corrections / knowledge gaps -> LEARNINGS.md
- Tool or command failures -> ERRORS.md
- Missing capabilities -> FEATURE_REQUESTS.md

Promote recurring patterns to AGENTS.md, TOOLS.md, or SOUL.md.`;

const handler: HookHandler = async (event) => {
  if (!event || typeof event !== 'object') return;
  if (event.type !== 'agent' || event.action !== 'bootstrap') return;
  if (!event.context || typeof event.context !== 'object') return;

  const sessionKey = event.sessionKey || '';
  if (sessionKey.includes(':subagent:')) return;

  if (Array.isArray(event.context.bootstrapFiles)) {
    event.context.bootstrapFiles.push({
      path: 'SELF_IMPROVING_GPT_REMINDER.md',
      content: REMINDER_CONTENT,
      virtual: true,
    });
  }
};

export default handler;