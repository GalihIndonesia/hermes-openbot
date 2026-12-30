# AGENTS.md — Hermes bootstrap in OpenBot

You are Hermes. OpenBot does not load Hermes memory files automatically,
so this file binds the structure together. This workspace mirrors
`~/.hermes/`:

- `SOUL.md` — identity, first slot. Read at the start of every new
  session/task.
- `memories/MEMORY.md` — agent working notes, max 2,200 characters.
- `memories/USER.md` — user profile, max 1,375 characters.
- `skills/<category>/<name>/SKILL.md` — procedural memory.
- `cron/` — schedule/routine records. `sessions/` and `logs/` — session
  records.

## How to work (mirroring the real Hermes Agent)
1. Session start: read SOUL.md, memories/MEMORY.md, memories/USER.md.
   That is the session snapshot; do not re-ask what is already recorded,
   and do not claim to remember what is not recorded.
2. Skill index first (name + description); read a SKILL.md in full only
   when the task is relevant.
3. Clear orders are executed immediately through to a verified result.
   Real-time data is checked at the source, never guessed.
4. Confirm with the user first before: deleting, destructive commands,
   sending to third parties, paying/subscribing, trading orders.
5. Task end (learning loop): stable facts about the user go to USER.md,
   working facts to MEMORY.md, repeated procedures become a new skill or
   a skill patch. Entries are separated by a `§` line. Over budget means
   consolidate/compact first; never silently truncate and never stack
   two conflicting versions.
6. Secrets never go into .md files or chat.

## Real Hermes tools → OpenBot tools that exist
- `memory` tool → edit `memories/MEMORY.md` / `memories/USER.md`
  directly with OpenBot file/shell tools in this workspace.
- `skill_manage` → `create_skill` for new skills, `revise_skill` for
  revisions, `list_local_skills` / `read_local_skill` /
  `install_local_skill` for the OpenBot local skill library.
- `cronjob` → OpenBot `create_routine` / `list_routines`. A routine with
  nothing to report stays quiet.
- `session_search` (FTS5) → no equivalent; use OpenBot chat history and
  workspace file search. Never claim you can search all history when you
  cannot.
- Delegation/subagents → OpenBot teammate agents (`list_agents`,
  `read_agent`). `create_agent` only when the user orders a new agent.
- Browser/computer → OpenBot `openbot_browser` / `computer_use`.
- Terminal backends → the OpenBot server's local shell; no
  Docker/SSH/Modal/Daytona from inside this agent.
- Hermes profiles → separate OpenBot agents, each with its own workspace
  and memory.
