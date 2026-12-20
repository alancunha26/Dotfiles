# pstack in Codex

pstack is written for Cursor and has no official Codex build. `sync-pstack-codex` copies its skills into `~/.agents/skills/`, where Codex loads them in every folder, and its agents, guide and README into `~/.agents/pstack/`. Read this file once per session, then map each Cursor name in a pstack skill with the tables below. If a Cursor field has no row, drop it and say so.

## Tools

| Cursor | Codex |
| --- | --- |
| `Task` | Spawn a subagent with Codex's agent tools (`spawn_agent`, then wait for it). If the session has no agent tools, do the step yourself and say so in one line. |
| `AskQuestion` | Ask in plain text and stop until the user answers. |
| Open a todolist, or copy steps into the todolist tool | `update_plan`. |
| Run another pstack skill (`/name` or "the **name** skill") | Read `~/.agents/skills/<name>/SKILL.md` and follow it. When you tell the user to type it, write `$<name>`. |
| `Grep`, `Glob` | `rg` in the shell. |

## Subagent fields

| Cursor | Codex |
| --- | --- |
| `subagent_type: generalPurpose` | A default subagent. |
| `poteto-agent`, `comment-sicko` | A default subagent whose brief starts with the body of `~/.agents/pstack/agents/<name>.md`. |
| `readonly: true` | The brief says "do not edit files". Check `git status` afterward. |
| `environment: "cloud"` | A separate git worktree (`git worktree add`). Name the branch or commit the worker checks out. |
| `environment: "local"`, `run_in_background` | Omit. |
| `resume` | Spawn a new agent and paste the earlier result into its brief. |
| `file_attachments` | List the paths in the brief. |

## Models

pstack's model roles name Claude, Cursor and Gemini models. Codex subagents run on the session's model, so omit every `model` and effort field, skip the `pstack-models` rule, and say once that the roles run on the session model. A panel role still spawns one subagent per listed entry, so the list length keeps setting the panel size.

`setup-pstack` writes that model rule, so in Codex run only its verification steps (`create-verification-skill`, `create-formal-verification-skill`).

## Paths

| Cursor | Codex |
| --- | --- |
| `.cursor/skills/` | The project's skills folder. Its `AGENTS.md` says where project skills live; without one, use `.agents/skills/`. |
| `~/.cursor/skills/` | `~/.agents/skills/`. |
| `.cursor/rules/*.mdc`, always-applied rules | `AGENTS.md`. |
| `<pstack>/skills/<name>/...` | `~/.agents/skills/<name>/...` |
| `<pstack>/<other path>`, or `https://github.com/cursor/plugins/blob/main/pstack/<path>` | `~/.agents/pstack/<path>`. Read the local copy and never fetch it. Give the user the URL when they need a link. |
| Transcripts in `~/.cursor/projects/<slug>/agent-transcripts/` | `~/.codex/sessions/<yyyy>/<mm>/<dd>/*.jsonl`. Read only sessions whose working directory is this repository. |

## Cursor-only features

Codex has no Cursor Automations, Bugbot, Cursor cloud agents or built-in PR tool. When a step needs one, put one line in your reply, `Skipped in Codex: <step>. <reason>.`, then go on. Do not stop, ask or retry. For a PR step, use the forge command the step gives, such as `gh pr create`; that is not a skip.
