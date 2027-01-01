#!/usr/bin/env bash
set -u

root=$(git -C "${1:-.}" rev-parse --show-toplevel) || exit 2
cd "$root" || exit 2
status=0
fail() { printf 'FAIL %s\n' "$1"; status=1; }

for file in README.md AGENTS.md docs/README.md; do
    [ -s "$file" ] || fail "$file missing or empty"
done

if [ -e CLAUDE.md ] || [ -L CLAUDE.md ]; then
    fail "CLAUDE.md belongs in .claude/ only"
fi
if [ ! -f .claude/CLAUDE.md ] || [ -L .claude/CLAUDE.md ] ||
    ! awk 'END { exit !(NR == 1 && $0 ~ /^@\.\.\/AGENTS\.md\r?$/) }' .claude/CLAUDE.md; then
    fail ".claude/CLAUDE.md must contain only @../AGENTS.md"
fi

# A personal ignore rule can hide a missing repository rule.
rule=$(git check-ignore --no-index -v -- docs/plans/) || {
    [ "$?" -eq 1 ] || exit 2
}
case "$rule" in
    .gitignore:*|docs/.gitignore:*)
        git check-ignore --no-index -q -- docs/plans/ || fail "plans directory is visible to Git" ;;
    *) fail "docs/plans/ needs a repository ignore rule" ;;
esac
tracked=$(git ls-files -- docs/plans/) || exit 2
[ -z "$tracked" ] || fail "tracked plans: $tracked"

if ! command -v python3 >/dev/null; then
    echo "UNVERIFIED skill checks require Python 3"
    exit 2
fi

# Isolated mode keeps modules in the audited checkout off the import path.
python3 -I - <<'PY'
from pathlib import Path
import re
import sys

try:
    import yaml
except ImportError:
    yaml = None

root = Path.cwd()
seen = set()
failed = False

def fail(path, reason):
    global failed
    failed = True
    print("FAIL", path, reason)

for base in map(Path, (".agents/skills", ".claude/skills", "skills")):
    if base.is_symlink() and not base.is_dir():
        fail(base, "broken directory link")
    if not base.is_dir():
        continue
    for folder in sorted(base.iterdir()):
        path = folder / "SKILL.md"
        if folder.is_symlink() and not folder.exists():
            fail(folder, "broken link")
        if not path.is_file():
            continue
        target = path.resolve()
        if root not in target.parents:
            fail(path, "outside checkout")
            continue
        if target in seen:
            continue
        seen.add(target)
        if yaml is None:
            continue
        text = path.read_text(encoding="utf-8")
        header = re.match(r"---\n(.*?)\n---(?:\n|$)", text, re.S)
        if not header:
            fail(path, "missing frontmatter")
            continue
        try:
            meta = yaml.safe_load(header[1])
        except yaml.YAMLError:
            fail(path, "invalid YAML")
            continue
        if not isinstance(meta, dict):
            fail(path, "expected a YAML mapping")
            continue
        if meta.get("name") != folder.name or not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", folder.name):
            fail(path, "name must match the kebab-case directory")
        desc = meta.get("description")
        if not isinstance(desc, str) or not re.search(r"\S.*\nKeywords:[ \t]*\S[^\n]*\s*\Z", desc):
            fail(path, "expected a trigger ending with a Keywords line")

print("Skill definitions found:", len(seen))
if seen and yaml is None:
    print("UNVERIFIED frontmatter requires PyYAML")
    sys.exit(2)
sys.exit(3 if failed else 0)
PY
case $? in
    0) ;;
    3) status=1 ;;
    *) exit 2 ;;
esac
[ "$status" -ne 0 ] || echo "PASS structural checks only"
exit "$status"
