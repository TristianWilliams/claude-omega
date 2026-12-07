#!/usr/bin/env bash
# Installs the Omega setup into ~/.claude. Safe to run again.
set -e
H="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
D="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$H/agents" "$H/skills" "$H/omega-template"
cp "$D"/agents/*.md "$H/agents/"
for s in "$D"/skills/*/; do
  n="$(basename "$s")"; mkdir -p "$H/skills/$n"; cp -r "$s". "$H/skills/$n/"
done
cp -r "$D"/template/. "$H/omega-template/"
python3 - "$H" "$D/CLAUDE-omega.md" <<'PY'
import json, os, re, sys
home, block_file = sys.argv[1], sys.argv[2]
# Settings: Opus as the boss at xhigh effort, Haiku workers at medium, compact at 40%.
p = os.path.join(home, "settings.json")
s = json.load(open(p)) if os.path.exists(p) else {}
s["model"] = "opus"
ms = s.setdefault("modelSettings", {})
ms.setdefault("claude-opus-5-5", {})["effortLevel"] = "xhigh"
ms.setdefault("claude-haiku-5-5", {})["effortLevel"] = "medium"
s.setdefault("env", {})["CLAUDE_AUTOCOMPACT_PCT_OVERRIDE"] = "40"
json.dump(s, open(p, "w"), indent=2)
# CLAUDE.md: add or replace the Omega block between its markers.
c = os.path.join(home, "CLAUDE.md")
text = open(c).read() if os.path.exists(c) else ""
block = open(block_file).read().strip()
pat = re.compile(r"<!-- omega:start -->.*?<!-- omega:end -->", re.S)
text = pat.sub(lambda m: block, text) if pat.search(text) else text.rstrip() + "\n\n" + block + "\n"
open(c, "w").write(text)
PY
echo "Omega installed in $H"
