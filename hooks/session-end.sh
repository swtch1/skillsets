#!/usr/bin/env bash
# Best-effort cleanup of this session's symlinks under <cwd>/.claude/skills/.
# We can identify them by the short-session-id suffix on each symlink basename.
set -u

sid_full="${CLAUDE_CODE_SESSION_ID:-}"
[ -n "$sid_full" ] || exit 0
sid="$(echo "${sid_full//-/}" | head -c 8)"

scope="$PWD/.claude/skills"
[ -d "$scope" ] || exit 0

removed=0
shopt -s nullglob
for link in "$scope"/*"__${sid}"; do
  [ -L "$link" ] || continue
  rm -f "$link"
  removed=$((removed + 1))
done

# Prune the dir if it's now empty. rmdir fails on non-empty dirs, so this never
# removes a `.claude/` the user has populated with settings.json or commands -
# do NOT replace with `rm -rf`.
rmdir "$scope" 2>/dev/null || true
rmdir "$PWD/.claude" 2>/dev/null || true

exit 0
