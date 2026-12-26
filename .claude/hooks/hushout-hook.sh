#!/usr/bin/env bash
# Layer 1: run hushout's Claude Code hook without machine-specific paths.
# hushout's own installer writes absolute Node and CLI paths into settings, which
# are not portable across machines, so this wrapper resolves hushout at run time.
# If hushout is not installed, the hook exits 0 and changes nothing, so Claude
# Code keeps working; the deny rules and sandbox settings still apply.
# Install once per machine (Node 22+): npm install -g hushout
set -uo pipefail
if command -v hushout >/dev/null 2>&1; then
  exec hushout hook
fi
root="${CLAUDE_PROJECT_DIR:-.}"
if [ -x "$root/node_modules/.bin/hushout" ]; then
  exec "$root/node_modules/.bin/hushout" hook
fi
cat >/dev/null || true
exit 0
