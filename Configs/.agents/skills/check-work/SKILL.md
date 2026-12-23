---
name: check-work
description: Who does the work and who checks it, across Claude and Codex. Use after finishing a change and before handing it back, before delegating work, starting an arena or interrogate panel, or making an image, and when a provider hits its usage limit.
---

# Check work

If the repo says who implements or how work is checked, follow the repo instead.

Whoever wrote a change never checks it.

1. Give the checker the task and the diff, not the writer's reasoning.
2. The checker runs the code and tries to break it. It does not edit the change.
3. Every problem it reports carries proof: a failing test or the exact steps and output.
4. The writer reproduces each problem, fixes the proven ones, and reports the rest to me as questions.

## In a Claude session

- Implementation runs on Claude, with the models in ~/.claude/rules/pstack-models.md.
- Codex checks a change where a bug is costly: auth, saved data, realtime sync, payments, a large feature. A fresh `opus high` agent checks the rest.
- Codex here means `delegate_task` on `codex`, `gpt-6.3-astra`, `reasoningEffort: high`. It also runs the arena cross-judge, the `inherit-parent` seat of an arena or interrogate panel, and images.

## In a Codex session

The Models table in ~/.agents/pstack/codex.md names who implements and who checks.

## Usage limits

I pay for both. When one provider hits its usage limit, run the work on the other and say so in one line. Without `delegate_task`, use the session's model and say so once.
