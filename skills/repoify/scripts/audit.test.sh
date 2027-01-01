#!/usr/bin/env bash
set -eu
audit="$(dirname "$0")/audit.sh"
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
git init -q "$repo"
mkdir -p "$repo/docs/plans" "$repo/.agents/skills/demo" "$repo/.claude"
ln -s ../.agents/skills "$repo/.claude/skills"
skill=$repo/.agents/skills/demo/SKILL.md
printf '%s\n' --- 'name: demo' 'description: |-' '  Trigger on previews.' '  Keywords: demo' --- > "$skill"

check() {
    code=0
    output=$(bash "$audit" "$repo") || code=$?
    if [ "$code" -ne "$1" ] || [[ "$output" != *"$2"* ]]; then
        printf 'Expected %s %s, got %s\n%s\n' "$1" "$2" "$code" "$output"
        exit 1
    fi
}

check 1 'FAIL AGENTS.md'
for file in AGENTS.md README.md docs/README.md; do
    echo '# Demo' > "$repo/$file"
done
echo TODO.md > "$repo/.gitignore"
check 1 'FAIL docs/plans/'
echo /docs/plans/ > "$repo/.gitignore"
check 1 'FAIL .claude/CLAUDE.md'
echo '@AGENTS.md' > "$repo/.claude/CLAUDE.md"
check 1 'FAIL .claude/CLAUDE.md'
printf '%s\n' '@../AGENTS.md' 'Extra instructions' > "$repo/.claude/CLAUDE.md"
check 1 'FAIL .claude/CLAUDE.md'
echo '@../AGENTS.md' > "$repo/.claude/CLAUDE.md"
echo '@AGENTS.md' > "$repo/CLAUDE.md"
check 1 'FAIL CLAUDE.md'
mv "$repo/CLAUDE.md" "$repo/old-import"
check 0 'Skill definitions found: 1'
touch "$repo/docs/plans/TODO.md"
git -C "$repo" add -f docs/plans/TODO.md
check 1 'FAIL tracked plans'
printf '%s\n' --- 'name: demo' 'description: some: text' --- > "$skill"
check 1 'invalid YAML'
echo PASS
