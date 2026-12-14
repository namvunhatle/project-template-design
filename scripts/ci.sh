#!/usr/bin/env bash
# Docs-only CI: this template is for design workspaces. Screens live in Figma;
# nothing here compiles, so CI checks the repo itself: leaked secrets /
# personal paths, broken relative links, and the rule files AGENTS.md tells
# sessions to read. Exit non-zero on failure.
set -euo pipefail

cd "$(dirname "$0")/.."

fail=0
err() { echo "::error::$*"; fail=1; }

scan() {
  local label="$1" pattern="$2" hits
  hits=$(grep -rInE "$pattern" . \
    --exclude-dir=.git \
    --exclude-dir=node_modules \
    --exclude-dir=dist \
    --exclude=ci.sh 2>/dev/null || true)
  if [ -n "$hits" ]; then
    err "$label found:"; echo "$hits"
  else
    echo "ok: no $label"
  fi
}

# Leaked secrets keep private repos private.
scan "private key material" "BEGIN [A-Z ]*PRIVATE KEY"
scan "GitHub token" "gh[pousr]_[A-Za-z0-9]{20,}"
scan "API key (oc_sk_)" "oc_sk_[A-Za-z0-9]+"
scan "AWS access key id" "AKIA[0-9A-Z]{16}"
# A home path named by username must not ship in docs, links or comments.
scan "personal absolute path" "/Users/[A-Za-z0-9._-]+/"

# Broken relative markdown links (anchors and external URLs are not checked).
broken=$(python3 - <<'PY'
import re, urllib.parse
from pathlib import Path
bad = []
for md in Path('.').rglob('*.md'):
    if '.git' in md.parts or 'node_modules' in md.parts:
        continue
    for m in re.finditer(r'\[[^\]]*\]\(([^)]+)\)', md.read_text(errors='ignore')):
        t = m.group(1).strip().split()[0].strip('<>')
        if t.startswith(('http://', 'https://', 'mailto:', '#')):
            continue
        p = urllib.parse.unquote(t.split('#')[0])
        if p and not (md.parent / p).exists():
            bad.append(f"{md}: {t}")
print('\n'.join(bad))
PY
)
if [ -n "$broken" ]; then
  err "broken relative links:"; echo "$broken"
else
  echo "ok: relative links resolve"
fi

# Files AGENTS.md requires: if one disappears, sessions design blind.
# Trim this list to what your project actually keeps.
for f in README.md AGENTS.md CLAUDE.md docs/DECISIONS.md docs/HANDOFF.md \
         docs/figma-workflow.md docs/design-system/foundations.md \
         docs/design-system/components.md docs/design-system/patterns.md \
         docs/design-system/checklist.md; do
  [ -f "$f" ] || err "missing required file: $f"
done
[ "$fail" -eq 0 ] && echo "ok: required docs present"

if [ "$fail" -ne 0 ]; then
  exit 1
fi

echo "ci: all checks passed"
