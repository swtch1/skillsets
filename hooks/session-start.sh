#!/usr/bin/env bash
# Symlink the skillsets CLI to a stable user-local path so skills can invoke it
# without depending on $CLAUDE_PLUGIN_ROOT (which is NOT set in LLM-invoked Bash).
set -u

if [ -z "${CLAUDE_PLUGIN_ROOT:-}" ]; then
  echo "skillsets SessionStart: CLAUDE_PLUGIN_ROOT is unset; cannot install ~/.cache/skillsets/bin/skillsets shim. Plugin skills will fail with 'command not found'." >&2
  exit 1
fi

bin_dir="$HOME/.cache/skillsets/bin"
mkdir -p "$bin_dir"
ln -sfn "${CLAUDE_PLUGIN_ROOT}/bin/skillsets" "$bin_dir/skillsets"

exit 0
