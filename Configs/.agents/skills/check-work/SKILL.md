---
name: check-work
description: Choose models and providers for delegation, second opinions, pstack panels and images. Use when a provider hits its usage limit too.
---

# Model and provider selection

Follow the repo's model and provider preferences when specified.

## In a Claude session

- Implementation runs on the session's own model and effort: start the subagent without `model` or `effort`. The pstack roles are in ~/.claude/rules/pstack-models.md.
- Codex handles second opinions.
- Codex here means `delegate_task` on `codex`, `gpt-6.3-astra`, `reasoningEffort: high`. It also runs every `gpt-6.3-astra` entry in pstack-models.md, and images.

## In a Codex session

The Models table in ~/.agents/pstack/codex.md assigns a model and provider to each role.

## Usage limits

I pay for both. When one provider hits its usage limit, run the work on the other and say so in one line. Without `delegate_task`, use the session's model and say so once.
