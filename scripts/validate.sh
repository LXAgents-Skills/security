#!/usr/bin/env bash
# Validate this skill repository: plugin manifests, every skills/*/SKILL.md, skills/auto, and the
# agent docs (AGENTS.md and .agents/**). Prints one line per problem; exits 1 if any.
set -u
cd "$(dirname "$0")/.." || exit 1

fail=0
problem() { echo "FAIL: $*"; fail=1; }

# 1. Manifests are valid JSON.
for f in .claude-plugin/plugin.json .claude-plugin/marketplace.json hooks/hooks.json; do
  [ -f "$f" ] || continue
  if command -v python3 >/dev/null 2>&1; then
    python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$f" 2>/dev/null || problem "$f is not valid JSON"
  elif command -v node >/dev/null 2>&1; then
    node -e 'JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))' "$f" 2>/dev/null || problem "$f is not valid JSON"
  fi
done
[ -f .claude-plugin/plugin.json ] || problem ".claude-plugin/plugin.json is missing"

# 2. Every skill folder has a SKILL.md whose frontmatter names it.
count=0
for dir in skills/*/; do
  [ -d "$dir" ] || continue
  count=$((count + 1))
  skill=$(basename "$dir")
  file="$dir/SKILL.md"
  if [ ! -f "$file" ]; then problem "$dir has no SKILL.md"; continue; fi
  [ "$(head -n1 "$file")" = "---" ] || problem "$file: frontmatter must start on line 1"
  front=$(awk 'NR==1{next} /^---$/{exit} {print}' "$file")
  name=$(printf '%s\n' "$front" | sed -n 's/^name: *//p' | head -n1)
  desc=$(printf '%s\n' "$front" | sed -n 's/^description: *//p' | head -n1)
  [ "$name" = "$skill" ] || problem "$file: name '$name' must equal the folder name '$skill'"
  printf '%s' "$name" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$' || problem "$file: name must be lowercase kebab-case"
  [ "${#name}" -le 64 ] || problem "$file: name is longer than 64 characters"
  [ -n "$desc" ] || problem "$file: description is missing"
  [ "${#desc}" -le 1024 ] || problem "$file: description is longer than 1024 characters"
done
[ "$count" -gt 0 ] || problem "no skills found under skills/"

# 3. Agent docs: frontmatter on line 1, unique file names under .agents/.
if [ -d .agents ]; then
  for f in AGENTS.md $(find .agents -name '*.md' | sort); do
    [ "$(head -n1 "$f")" = "---" ] || problem "$f: frontmatter must start on line 1"
  done
  dups=$(find .agents -name '*.md' ! -name SKILL.md -exec basename {} \; | sort | uniq -d)
  [ -z "$dups" ] || problem "duplicate file names under .agents/: $dups"
fi

# 4. skills/auto lists every skill, with the id and description the skill itself carries.
auto=skills/auto/SKILL.md
if [ -f "$auto" ]; then
  plugin=$(sed -n 's/.*"name": *"\([^"]*\)".*/\1/p' .claude-plugin/plugin.json | head -n1)
  for dir in skills/*/; do
    [ -d "$dir" ] || continue
    skill=$(basename "$dir")
    [ "$skill" = auto ] && continue
    grep -qF "\`${plugin}:${skill}\`" "$auto" || problem "$auto has no entry for ${plugin}:${skill}"
    d=$(awk 'NR==1{next} /^---$/{exit} /^description:/{sub(/^description: */,""); print; exit}' "${dir}SKILL.md")
    grep -qF -- "- **Description:** $d" "$auto" || problem "$auto: description of $skill differs from its SKILL.md"
  done
  for id in $(grep -o '^- \*\*Id:\*\* `[^`]*`' "$auto" | sed 's/.*`\(.*\)`/\1/'); do
    [ -d "skills/${id#*:}" ] || problem "$auto lists $id, which has no folder under skills/"
  done
else
  problem "$auto is missing"
fi

# 5. A skill stands alone: only skills/auto may name another skill.
for file in skills/*/SKILL.md; do
  [ "$file" = "$auto" ] && continue
  grep -nE "the \`[a-z0-9-]+\` skill|\`${plugin}:[a-z0-9-]+\`" "$file" >/dev/null 2>&1 && problem "$file names another skill; only $auto may"
done

if [ "$fail" -eq 0 ]; then echo "OK: $count skill(s) valid"; fi
exit "$fail"
