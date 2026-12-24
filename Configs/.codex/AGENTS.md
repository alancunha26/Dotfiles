# CLAUDE.md

How I want to be worked with, in every repo on terra. Claude loads this file through an import in ~/.claude/CLAUDE.md.

A repo's own instructions win on conflict: its AGENTS.md or CLAUDE.md, rules, skills and hooks.

## Chat replies

- Every reply to me follows the unslop rules. In Claude a session hook loads them. In Codex, read ~/.agents/skills/unslop/SKILL.md before your first reply. Conclusion first, short, plain. If I say I didn't understand, restate it plainly.
- A question is read-only. Explain, then wait. Change nothing until I ask for a change.
- On this machine, make the judgement call and state it in one line ("Decided: X, because Y"). Ask only before something irreversible or outward-facing.

## Where rules go

- Do not use the auto-memory system. This file holds only what must be in context in every repo. Code standards and ways of working go in the repo's AGENTS.md, or in its CLAUDE.md when it has no AGENTS.md. A procedure goes in a skill.
- A committed CLAUDE.md or AGENTS.md in a shared repo is a team change: propose it, don't write it. Never edit ~/.claude/skills/synced/ (account-managed).
- When a correction repeats, encode it as a script, lint, hook, or test instead of another line here.

## Skills

- In Claude, second opinions, images and every `gpt-6.3-astra` entry in pstack-models.md run through `delegate_task` on `codex`: `gpt-6.3-astra`, `reasoningEffort: high`.
- When a provider hits its usage limit, or `delegate_task` is missing, use the one you have: `claude-opus-5-6` or `gpt-6.3-astra`, at high. Keep panels at two seats, skip the arena judge, and say in one line that the opinion isn't independent.
- In Codex, read ~/.agents/pstack/codex.md once per session, before you follow a pstack skill or start a subagent.
