---
name: check-work
description: Choose models and providers for delegation, second opinions, pstack panels and images. Use when a provider hits its usage limit too.
---

# Model and provider selection

Follow the repo's model and provider preferences when specified.

## In a Claude session

- Implementation runs on Claude, with the models in ~/.claude/rules/pstack-models.md.
- Codex handles second opinions.
- Codex here means `delegate_task` on `codex`, `gpt-6.3-astra`, `reasoningEffort: high`. It also runs the arena cross-judge, the `inherit-parent` seat of an arena or interrogate panel, and images.

## In a Codex session

The Models table in ~/.agents/pstack/codex.md assigns a model and provider to each role.

## Usage limits

I pay for both. When one provider hits its usage limit, run the work on the other and say so in one line. Without `delegate_task`, use the session's model and say so once.
