---
name: list-skillsets
description: List available skillsets (bundles of skills) and which are currently loaded in this session. Use when the user says "list skillsets", "what skillsets are available", "what's loaded", or wants to discover bundles before loading one.
---

# List skillsets

Shows every available set and marks the ones currently loaded in this session.

## Run

```bash
~/.cache/skillsets/bin/skillsets list
```

To inspect one set's members:

```bash
~/.cache/skillsets/bin/skillsets show <set-name>
```

Report the names, descriptions, and `[loaded in this session]` markers verbatim to the user.
