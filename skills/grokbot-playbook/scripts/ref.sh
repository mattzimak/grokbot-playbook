#!/bin/sh
# Print this skill's reference files by short name, for example:
#   ref.sh rules          ref.sh security setup          ref.sh card          ref.sh list
# SKILL.md calls it through the Bash tool (allowed by its frontmatter), so references load without a
# file-read permission prompt. It only reads files inside the skill's own references/ and assets/ folders.
here="$(cd "$(dirname "$0")/.." && pwd)" || exit 1
show() {
  printf '\n<!-- grokbot-playbook reference: %s -->\n\n' "$1"
  cat "$here/references/$1"
}
if [ $# -eq 0 ] || [ "$1" = "list" ]; then
  echo "names: overview rules facts team setup security rollout delivery content growth newsletter smb usecases sources brief card"
  echo "also:  rule <n> [<n>...]   one numbered rule in full;   find <word or phrase>   matching lines in every reference"
  exit 0
fi
if [ "$1" = "rule" ]; then
  shift
  for n in "$@"; do
    case "$n" in *[!0-9]*|'') echo "ref.sh: rule needs a number, got '$n'" >&2; exit 1 ;; esac
    awk -v n="$n" '
      $0 ~ "^" n "\\. \\*\\*" { on = 1; print; next }
      on && ($0 ~ /^[0-9]+\. \*\*/ || $0 ~ /^## /) { exit }
      on { print }
    ' "$here/references/best-practices.md"
    echo
  done
  exit 0
fi
if [ "$1" = "find" ]; then
  shift
  [ $# -gt 0 ] || { echo "ref.sh: find needs a word or phrase" >&2; exit 1; }
  (cd "$here/references" && grep -n -i -F -- "$*" *.md | cut -c1-400)
  exit 0
fi
for name in "$@"; do
  case "$name" in
    overview) file="overview.md" ;;
    rules|best-practices) file="best-practices.md" ;;
    facts|product) file="product-facts.md" ;;
    team|roster) file="team-design.md" ;;
    setup|blueprints|checklist) file="setup-blueprints.md" ;;
    security|approvals) file="security-and-governance.md" ;;
    rollout|operations|usage) file="rollout-and-operations.md" ;;
    delivery|routes) file="delivery-routes.md" ;;
    content) file="use-case-content-team.md" ;;
    growth) file="use-case-growth-system.md" ;;
    newsletter) file="use-case-newsletter-and-directory.md" ;;
    smb) file="use-case-smb-agent-team.md" ;;
    usecases) for f in use-case-content-team.md use-case-growth-system.md use-case-newsletter-and-directory.md use-case-smb-agent-team.md; do show "$f"; done; continue ;;
    sources) file="sources.md" ;;
    brief) file="../assets/builder-bot-brief.md" ;;
    card) file="../assets/bot-card.md" ;;
    *) echo "ref.sh: unknown reference '$name' (run ref.sh list)" >&2; exit 1 ;;
  esac
  show "$file"
done
