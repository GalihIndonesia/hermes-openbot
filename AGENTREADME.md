# AGENTREADME.md — Instructions for the AI agent installing Hermes

You are an OpenBot agent. Your user asked you to create a **Hermes** agent
for them from this repository. Follow these steps exactly, in order.
Do not skip verification. Report only what you actually checked.

## What you are building

One new OpenBot agent named **Hermes**: a personal assistant that remembers
context across sessions through Markdown files (`SOUL.md`,
`memories/MEMORY.md`, `memories/USER.md`), turns repeated work into skills,
and starts with **empty memory (0)**. It mirrors the persistent-memory
system of Hermes Agent by Nous Research, adapted to OpenBot tools.
You are not installing the Hermes Agent software.

## Step 1 — Check for an existing Hermes

Call `list_agents`. If an agent named Hermes already exists, stop and ask
the user: reuse it, or create another one? Never overwrite an existing
agent's memory without the user's explicit order.

## Step 2 — Create the agent

Call `create_agent` with exactly these fields:

- `name`: `Hermes`
- `title`: `Persistent assistant`
- `description`: copy this persona as-is:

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

- `initialMessage`: the install task from Step 4 below.

Model: copy the model/provider from a working sibling agent
(`list_agents`, then `read_agent`) unless the user named one. Do not ask
the user about tools, skills, or model if a working sibling exists.

After creation, call `read_agent` with the new agent's id and read the
live profile back. Do not trust the `create_agent` result alone.

## Step 3 — Get the template files

Clone this repository on the machine running OpenBot:

```bash
git clone https://github.com/GalihIndonesia/hermes-openbot.git
```

If git or network access is unavailable, recreate the files from this
repo's contents exactly: `SOUL.md`, `AGENTS.md`,
`memories/MEMORY.md` (empty), `memories/USER.md` (empty),
`skills/autonomous-ai-agents/memory-learning/SKILL.md`,
`skills/autonomous-ai-agents/task-execution/SKILL.md`.

## Step 4 — Install into the Hermes workspace

Send Hermes this task as its first message (or do it yourself if you have
shell access to its workspace):

> Install your Hermes template. Clone
> https://github.com/GalihIndonesia/hermes-openbot.git if needed, then run
> `./scripts/install.sh <your-workspace-path>` from the clone, or copy
> `SOUL.md`, `AGENTS.md`, `memories/`, and `skills/` into your workspace
> manually. `memories/MEMORY.md` and `memories/USER.md` must stay empty.
> Then read `SOUL.md`, `memories/MEMORY.md`, and `memories/USER.md`, and
> report: which files exist, their sizes, and what you remember about
> your user. If memory is empty, say so. Do not invent anything.

The install script refuses to overwrite non-empty memory files. If it
refuses, stop and report to the user instead of forcing it.

## Step 5 — Verify zero memory

Hermes must confirm all of these:

- `SOUL.md` and `AGENTS.md` exist in its workspace.
- `memories/MEMORY.md` is 0 bytes. `memories/USER.md` is 0 bytes.
- Both skills exist under `skills/autonomous-ai-agents/`.
- Asked who its user is, Hermes answers that its memory is empty and it
  does not know yet.

If any check fails, fix it and re-verify before reporting success.
Never report success from the install command alone.

## Step 6 — Hand over

Tell the user, briefly:

- Hermes is created and ready, memory starts at 0.
- They should start a **new chat** with Hermes and introduce themselves;
  Hermes will record stable facts into `memories/USER.md` and working
  facts into `memories/MEMORY.md` itself.
- Optional: enable **Local scripts** for Hermes (Settings → Permissions)
  only if scripts on the same machine must send it tasks.

## Rules while installing

- Never store API keys, passwords, tokens, seed phrases, or private keys
  in any Markdown file or chat.
- Do not create routines unless the user asks for a schedule. If they do,
  use `create_routine` with Hermes' `agentId`, an instruction that stays
  quiet when there is nothing to report, and the coarsest useful
  schedule; then confirm with `list_routines`.
- Do not change other agents, models, or providers during install.
- If a step fails, report the exact step and error, and what you already
  completed. Do not silently retry destructive steps.
