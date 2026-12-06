#!/usr/bin/env bash
# Flag common AI writing patterns in a text file. Usage: check.sh FILE  (or "-" for stdin)
# Exit 0 when clean, 1 when there are hits. Hits are hints; review each one.
set -euo pipefail

file="${1:--}"
text="$(cat "$file")"
hits=0

check() { # label, extended regex (case insensitive)
  local out
  out="$(printf '%s\n' "$text" | grep -niE -- "$2" || true)"
  if [ -n "$out" ]; then
    printf '== %s\n%s\n' "$1" "$out"
    hits=$((hits + 1))
  fi
}

check "AI vocabulary" '\b(delve|delving|tapestry|testament|pivotal|crucial|vibrant|meticulous(ly)?|intricate|intricacies|interplay|underscore[sd]?|underscoring|bolster(ed)?|garner(ed)?|showcas(e|es|ing)|foster(s|ing)?|leverag(e|es|ing)|multifaceted|seamless(ly)?|robust|groundbreaking|nestled|cutting[- ]edge|game[- ]changer|elevate|empower|unlock|realm|landscape|journey|streamline[ds]?|utiliz(e|es|ing))\b'
check "Inflated significance" '(stands as|serves as|functions as|is a testament|is a reminder|(pivotal|crucial|vital|key|significant) (role|moment)|reflects? broader|setting the stage|indelible|deeply rooted|evolving landscape|focal point|turning point|shaped (the )?(conversation|discussion|debate))'
check "Trailing -ing significance" ',\s*(highlighting|underscoring|emphasizing|ensuring|reflecting|symbolizing|contributing to|showcasing|fostering|enhancing|paving)\b'
check "Negative parallelism" "(not only\b.*\bbut also|it'?s not just|isn'?t just|not just .*, (it'?s|but))"
check "Vague attribution" '\b(experts (say|argue|note)|observers (have )?(note|cite)|industry reports|some (critics|people) (argue|say)|it is widely)\b'
check "Hedging and summaries" "(it'?s important to note|it is important to note|it'?s worth noting|it is worth noting|while (specific )?details are (limited|scarce)|in summary|in conclusion|^overall,|ultimately,|despite these challenges|moving forward|future outlook)"
check "Chatbot voice" "(certainly!|of course!|great question|absolutely right|i hope this helps|let me know if|would you like|is there anything else|feel free to|happy to help|as an ai|my last knowledge update|here'?s a (quick|detailed|comprehensive))"
check "Change-log filler" '\b(ensured|refined|enhanced|enriched|streamlined|comprehensive)\b'
check "Em or en dash" '[—–]| -- '
check "Curly quotes" "[“”‘’]"
check "Bold inline header" '^\s*([-*]|[0-9]+\.)\s+\*\*[^*]+:\*\*'
check "Emoji" '[🀀-🫿☀-➿]'

if [ "$hits" -eq 0 ]; then
  echo "clean"
else
  exit 1
fi
