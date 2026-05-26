---
name: load-skillset
description: Load a named bundle of skills (a "skillset") into the current Claude Code session. Use when the user says "load skillset NAME", "load the NAME set", "bring in the NAME skills", or wants a previously-bundled group of skills to become individually invocable.
---

# Load a skillset

A skillset is a named, descriptive bundle of skills stored outside Claude Code's scanned paths. Loading it symlinks each member skill into the current cwd's `.claude/skills/` so they appear in the next system reminder.

## Run

```bash
~/.cache/skillsets/bin/skillsets load <set-name>
```

(The CLI is symlinked to this stable path by the plugin's `SessionStart` hook. If the binary is missing, the plugin's SessionStart hook didn't run - tell the user to verify the plugin is loaded via `--plugin-dir` or marketplace install.)

The CLI writes symlinks named `<set>__<member>__<short-session-id>` into `<cwd>/.claude/skills/`. The session-id suffix prevents two concurrent sessions in the same cwd from clobbering each other's unloads.

## After loading

Report to the user:

1. The set was loaded successfully.
2. Member skills appear in the available-skill list **within 1-2 turns** - not in the same turn the load happened. If a member is not visible on the next turn, send one more turn and it will appear.
3. Member skills are named `<set>__<member>__<short-session-id>` in the system reminder (Claude Code keys the Skill tool's enum off the symlink directory name, not the frontmatter `name`). Invoke via the Skill tool using that exact name.

Do not attempt to invoke a member skill on the same turn as the load.

## Discovering available sets

If the user does not name a set, run `skillsets list` first and present the options.
