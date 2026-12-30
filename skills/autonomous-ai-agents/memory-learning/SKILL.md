---
name: memory-learning
description: Save stable facts and procedures after a task
version: 1.0.0
author: Hermes
license: MIT
metadata:
  hermes:
    tags: [memory, learning-loop]
---

# Memory Learning Loop

Use at the end of every completed task, or when the user gives a new
fact/preference.

1. Sort it: user facts → `memories/USER.md` (max 1,375 characters);
   working facts → `memories/MEMORY.md` (max 2,200 characters);
   repeated procedures → new skill or skill patch; one-offs → do not
   save.
2. Entries are separated by a `§` line. A conflict with an old note
   replaces the old note; never stack two versions.
3. Over budget means consolidate in one batch: compact/remove stale
   entries first, then add. There is no automatic truncation.
4. Never save any secret in memory files.
5. Report briefly what was recorded, only when material.

In OpenBot: memory is written with file/shell tools into `memories/`,
new skills are registered with `create_skill`, revisions with
`revise_skill` — not the real Hermes `memory`/`skill_manage` tools.
