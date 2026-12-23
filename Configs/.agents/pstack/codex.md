# pstack in Codex

pstack is written for Cursor and has no official Codex build. `sync-pstack-codex` copies its skills into `~/.agents/skills/`, where Codex loads them in every folder, and its agents, guide and README into `~/.agents/pstack/`. Read this file once per session, then map each Cursor name in a pstack skill with the tables below. If a Cursor field has no row, drop it and say so.

## Tools

| Cursor                                                     | Codex                                                                                                                                                        |
| ---------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `Task`                                                     | Spawn a subagent with Codex's agent tools (`spawn_agent`, then wait for it). If the session has no agent tools, do the step yourself and say so in one line. |
| `AskQuestion`                                              | Ask in plain text and stop until the user answers.                                                                                                           |
| Open a todolist, or copy steps into the todolist tool      | `update_plan`.                                                                                                                                               |
| Run another pstack skill (`/name` or "the **name** skill") | Read `~/.agents/skills/<name>/SKILL.md` and follow it. When you tell the user to type it, write `$<name>`.                                                   |
| `Grep`, `Glob`                                             | `rg` in the shell.                                                                                                                                           |

## Subagent fields

| Cursor                                      | Codex                                                                                          |
| ------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| `subagent_type: generalPurpose`             | A default subagent.                                                                            |
| `poteto-agent`, `comment-sicko`             | A default subagent whose brief starts with the body of `~/.agents/pstack/agents/<name>.md`.    |
| `readonly: true`                            | The brief says "do not edit files". Check `git status` afterward.                              |
| `environment: "cloud"`                      | A separate git worktree (`git worktree add`). Name the branch or commit the worker checks out. |
| `environment: "local"`, `run_in_background` | Omit.                                                                                          |
| `resume`                                    | Spawn a new agent and paste the earlier result into its brief.                                 |
| `file_attachments`                          | List the paths in the brief.                                                                   |

## Models

pstack's model roles name Claude, Cursor and Gemini models. Skip the `pstack-models` rule and pick by the work, for every subagent, with or without a pstack skill. A model I name in the request wins.

| Work                                                                             | Runs on                                                                                                                                                                     |
| -------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Everyday coding, small mechanical edits                                          | `gpt-6.2-sol`, effort `medium`, through `delegate_task` on `codex`.                                                                                                         |
| Hard work: an unclear bug, a design across modules, concurrency, judgment, prose | `gpt-6.3-astra`, effort `high`, through `delegate_task` on `codex`. When the session already runs on Astra at `high` or below, use `spawn_agent` with no `model` or effort. |
| The check of every finished change, a second opinion, the arena judge            | `claude-opus-5-6`, effort `high`, through `delegate_task` on `claudeAgent`.                                                                                                 |
| A panel (`arena runners`, `interrogate reviewers`)                               | Two seats: `claude-opus-5-6` at effort `high` on `claudeAgent`, and `gpt-6.3-astra` at effort `high` on `codex`. Drop the Fable seat.                                       |
| Images                                                                           | Codex.                                                                                                                                                                      |

Never start a subagent at `max`, `ultra` or `persistent` unless I ask for it in the request. `claude-opus-5-6` replaces every `claude-opus-*` slug in a pstack skill and has no fast mode.

`setup-pstack` writes that model rule, so in Codex run only its verification steps (`create-verification-skill`, `create-formal-verification-skill`).

## Paths

| Cursor                                                                                  | Codex                                                                                                            |
| --------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `.cursor/skills/`                                                                       | The project's skills folder. Its `AGENTS.md` says where project skills live; without one, use `.agents/skills/`. |
| `~/.cursor/skills/`                                                                     | `~/.agents/skills/`.                                                                                             |
| `.cursor/rules/*.mdc`, always-applied rules                                             | `AGENTS.md`.                                                                                                     |
| `<pstack>/skills/<name>/...`                                                            | `~/.agents/skills/<name>/...`                                                                                    |
| `<pstack>/<other path>`, or `https://github.com/cursor/plugins/blob/main/pstack/<path>` | `~/.agents/pstack/<path>`. Read the local copy and never fetch it. Give the user the URL when they need a link.  |
| Transcripts in `~/.cursor/projects/<slug>/agent-transcripts/`                           | `~/.codex/sessions/<yyyy>/<mm>/<dd>/*.jsonl`. Read only sessions whose working directory is this repository.     |

## Cursor-only features

Codex has no Cursor Automations, Bugbot, Cursor cloud agents or built-in PR tool. When a step needs one, put one line in your reply, `Skipped in Codex: <step>. <reason>.`, then go on. Do not stop, ask or retry. For a PR step, use the forge command the step gives, such as `gh pr create`; that is not a skip.
