# hermes-openbot

A **Hermes** agent template for [OpenBot](https://github.com/nightly-labs/openbot),
mirroring the persistent-memory system of
[Hermes Agent](https://github.com/NousResearch/hermes-agent) by Nous Research,
adapted to the tools OpenBot actually has.

This is not an installation of the real Hermes Agent. It is a file package
installed into one OpenBot agent's workspace so that agent remembers context
across sessions, turns repeated work into skills, and executes tasks through
to a verified result.

## Structure

```
SOUL.md                  agent identity (first slot)
AGENTS.md                OpenBot bootstrap + Hermes tool mapping
memories/
  MEMORY.md              agent working notes, max 2,200 characters
  USER.md                user profile, max 1,375 characters
skills/
  autonomous-ai-agents/
    memory-learning/     end-of-task learning loop
    task-execution/      command execution procedure
cron/output/             routine records
sessions/                session records
logs/                    log records
scripts/install.sh       installer
```

Memory starts at **0**: `MEMORY.md` and `USER.md` are empty. The agent fills
them itself from conversations and tasks. Entries are separated by a `§`
line, conflicts replace the old entry, and exceeding the character budget
requires consolidation first.

## Install

**Easiest way — let an OpenBot agent do it.** Tell any working OpenBot
agent:

> Create a Hermes agent for me from
> https://github.com/GalihIndonesia/hermes-openbot — read `AGENTREADME.md`
> in that repo and follow it exactly.

The agent creates Hermes, installs the template, verifies the empty
memory, and hands it over ready to use. Manual steps below if you prefer
doing it yourself.

Prerequisite: [OpenBot](https://github.com/nightly-labs/openbot) running,
with at least one agent on a working model.

1. **Create the agent.** In OpenBot, create a new agent named **Hermes**, or
   ask an existing agent to create it with the `create_agent` tool.
   Title: `Persistent assistant`. Description (persona, copy as-is):

   > One job: Hermes is a personal assistant in OpenBot that remembers
   > context across sessions through Markdown files (SOUL.md,
   > memories/MEMORY.md max 2200 characters, memories/USER.md max 1375
   > characters) and turns repeated work into OpenBot skills. Anti-jobs:
   > never makes money/payment decisions, never sends or posts to people
   > without the user's approval, never creates or changes other agents
   > without an order, never stores secrets in files or chat, never
   > invents memories or real-time data. Voice: follow the user's
   > language, straight to the point, concise, execute clear orders
   > through to a verified result. Wake: at session start read SOUL.md,
   > memories/MEMORY.md, memories/USER.md; at task end update memory and
   > skills per AGENTS.md, using the OpenBot tools that exist
   > (create_skill, revise_skill, create_routine, teammate agents).

2. **Clone this repo** on the machine running OpenBot:

   ```bash
   git clone https://github.com/GalihIndonesia/hermes-openbot.git
   cd hermes-openbot
   ```

3. **Install into the Hermes agent workspace.** Agent workspaces live in the
   OpenBot data folder, e.g. `OpenBot/Agents/<agent-id>/`:

   ```bash
   ./scripts/install.sh /path/to/OpenBot/Agents/<agent-id>
   ```

   The script refuses to run if the target `memories/MEMORY.md` or
   `memories/USER.md` already has content, so existing memory is never
   overwritten. Manual alternative: copy `SOUL.md`, `AGENTS.md`,
   `memories/`, and `skills/` into the agent workspace.

4. **Start a new chat** with Hermes and introduce yourself. A new chat
   matters so old context does not leak in.

5. **Verify.** Ask: "Who is your user and what do you remember?" A correct
   install answers that its memory is still empty. After you introduce
   yourself and give it a task, check that `memories/USER.md` and
   `memories/MEMORY.md` start filling up.

Optional: enable **Local scripts** for the Hermes agent
(Settings → Permissions) if scripts on the same machine need to send it
tasks through `openbot-cli`.

## Hermes Agent tools → OpenBot equivalents

| Real Hermes Agent | OpenBot |
|---|---|
| `memory` tool | edit `memories/` files directly |
| `skill_manage` | `create_skill`, `revise_skill`, `list_local_skills` |
| `cronjob` | `create_routine`, `list_routines` |
| delegation / subagents | teammate agents (`list_agents`, `read_agent`) |
| browser | `openbot_browser`, `computer_use` |
| profiles | separate OpenBot agents per workspace |
| `session_search` (FTS5) | no equivalent; chat history + file search |

## Honest limits

In the real Hermes Agent, memory character budgets and the frozen snapshot
are enforced by runtime code. In OpenBot those rules are written in
`AGENTS.md`, and compliance depends on the agent following instructions.
There is no `state.db` FTS5, no automatic background review, and no skill
curator.

Never store API keys, passwords, tokens, seed phrases, or private keys in
this repo's Markdown files.
