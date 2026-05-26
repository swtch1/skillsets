---
name: unload-skillset
description: Unload a previously-loaded skillset, removing its member skills from the current session's available-skill list. Use when the user says "unload skillset NAME", "remove the NAME set", or wants previously-loaded bundled skills to go away.
---

# Unload a skillset

Removes the symlinks created by `load-skillset` so the member skills disappear from the next system reminder.

## Run

```bash
~/.cache/skillsets/bin/skillsets unload <set-name>
```

## After unloading

Tell the user:

1. The set was unloaded.
2. Member skills disappear from the available-skill list on **the next turn**, for the same reason that loading takes effect on the next turn.

If the user does not name a set, run `~/.cache/skillsets/bin/skillsets status` first and present what's currently loaded.
