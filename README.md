# skillsets

A Claude Code plugin that bundles named groups of skills behind a single advertised loader. Members stay quiet by default and become individually invocable only when the set is loaded for the current session.

## Why

Every installed skill pays a token cost in every session's system reminder. A user with 10 domain-specific skills they only need occasionally is paying for them all the time. `skillsets` collapses that to one line - the loader - and lets you bring in the bundle on demand.

## How it works

- Sets live at `~/.config/skillsets/sets/<name>/`, **outside** every path Claude Code scans for skills. Members are invisible until a set is loaded.
- The plugin advertises three always-on skills: `load-skillset`, `unload-skillset`, `list-skillsets`.
- `load-skillset` symlinks each member into `<cwd>/.claude/skills/<set>__<member>__<short-session-id>/`. Claude Code rescans the cwd's skills directory between turns; member skills appear in the system reminder within 1-2 turns.
- `unload-skillset` removes the symlinks. Members disappear within 1-2 turns.
- A `SessionEnd` hook removes the session's symlinks on exit and prunes the empty `.claude/` dir.

## Scoping

**Per-cwd, with soft per-session isolation.** Symlinks include the short session ID so two concurrent Claude Code sessions in the same cwd won't trample each other's unloads. Members loaded by session A are still visible to a concurrent session B in the same cwd - true per-session isolation is not achievable since `--add-dir` does **not** add new skill-scanning paths (despite what the docs suggest).

## Defining a set

```
~/.config/skillsets/sets/architecture/
+-- set.json
+-- skills/
    +-- refactor-detector/SKILL.md
    +-- adr-writer/SKILL.md
```

`set.json`:

```json
{
  "name": "architecture",
  "description": "Skills for refactoring and architecture decision records.",
  "members": ["refactor-detector", "adr-writer"]
}
```

## CLI

```
skillsets list                 # list available sets, mark loaded ones
skillsets show <set>           # print a set's manifest and members
skillsets load <set>           # symlink member skills into <cwd>/.claude/skills/
skillsets unload <set>         # remove this session's symlinks for <set>
skillsets status               # show what's loaded in this session
skillsets gc [--all]           # remove this-session symlinks (or all)
skillsets paths                # print resolved paths
```

## Invocation

Once loaded, members appear in the system reminder as `<set>__<member>__<short-session-id>` (the symlink directory's name - Claude Code keys the Skill tool's enum off the directory, not the frontmatter `name`). Invoke via the Skill tool with that exact name.

## Gotchas

- **Two-turn delay** before members become invocable: one for the file to appear, sometimes a second for the rescan to register.
- **Directory-name collisions** within a single set must be avoided by the set author.
- **`gitignore`** `.claude/skills/` in any repo where you'll be loading sets, unless you want symlinks tracked.

## Installation

For local development:

```
claude --plugin-dir /path/to/skillsets
```

To install as a published plugin, add it to a Claude Code marketplace.
