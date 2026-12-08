#!/usr/bin/env bash
# Point each AI agent on this machine at the skills in this toolbox.
#
# Every skill here (<project>/skills/<skill>/SKILL.md) gets one link in each
# agent's own skills folder. The link points back to the toolbox, so an edit
# made here is the edit every agent sees. Nothing is copied.
#
# Run it again after adding, renaming or removing a skill. It is safe to run
# as often as you like.
#
#   ./link-agents.sh           make and repair the links
#   ./link-agents.sh --check   change nothing; say what would be done

set -euo pipefail

TOOLBOX="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

# Where each agent reads a person's own skills.
AGENT_NAMES=("Claude Code" "Codex" "Gemini (Antigravity)")
AGENT_DIRS=("$HOME/.claude/skills" "$HOME/.agents/skills" "$HOME/.gemini/config/skills")

CHECK=0
if [[ "${1:-}" == "--check" ]]; then
  CHECK=1
elif [[ $# -gt 0 ]]; then
  echo "usage: ./link-agents.sh [--check]" >&2
  exit 2
fi

# Every skill in the toolbox, as the path of its folder.
skills=()
while IFS= read -r file; do
  skills+=("$(dirname "$file")")
done < <(find "$TOOLBOX" -mindepth 4 -maxdepth 4 -name SKILL.md -path '*/skills/*' -not -path '*/.git/*' | sort)

# Two projects must not use the same skill name: each agent has one flat folder.
doubled="$(for s in ${skills[@]+"${skills[@]}"}; do basename "$s"; done | sort | uniq -d)"
if [[ -n "$doubled" ]]; then
  echo "These skill names are used in more than one project. Rename one of each:" >&2
  echo "$doubled" >&2
  exit 1
fi

problems=0

for i in "${!AGENT_DIRS[@]}"; do
  name="${AGENT_NAMES[$i]}"
  dir="${AGENT_DIRS[$i]}"
  echo "$name  ($dir)"

  if [[ $CHECK -eq 0 ]]; then
    mkdir -p "$dir"
  fi

  # Remove links into the toolbox whose skill is gone.
  if [[ -d "$dir" ]]; then
    for entry in "$dir"/*; do
      [[ -L "$entry" ]] || continue
      target="$(readlink "$entry")"
      [[ "$target" == "$TOOLBOX"/* ]] || continue
      if [[ ! -f "$target/SKILL.md" ]]; then
        echo "  remove  $(basename "$entry")  (its skill is no longer in the toolbox)"
        if [[ $CHECK -eq 0 ]]; then
          rm "$entry"
        fi
      fi
    done
  fi

  for skill in ${skills[@]+"${skills[@]}"}; do
    link="$dir/$(basename "$skill")"
    if [[ -L "$link" && "$(readlink "$link")" == "$skill" ]]; then
      echo "  ok      $(basename "$skill")"
    elif [[ -L "$link" && "$(readlink "$link")" == "$TOOLBOX"/* ]]; then
      echo "  repoint $(basename "$skill")"
      if [[ $CHECK -eq 0 ]]; then
        rm "$link"
        ln -s "$skill" "$link"
      fi
    elif [[ -e "$link" || -L "$link" ]]; then
      echo "  SKIPPED $(basename "$skill")  (something else is already at $link; it was left alone)"
      problems=1
    else
      echo "  link    $(basename "$skill")"
      if [[ $CHECK -eq 0 ]]; then
        ln -s "$skill" "$link"
      fi
    fi
  done
done

if [[ $problems -ne 0 ]]; then
  echo
  echo "Some skills were skipped. Move or rename what is in the way, then run this again."
  exit 1
fi
