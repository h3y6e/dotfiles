#!/bin/sh
set -eu
i=$(cat)
d=$(printf %s "$i" | jq -r .workspace.project_dir)
[ "$(git -C "$d" rev-parse --abbrev-ref origin/HEAD 2>/dev/null)" = "origin/$(git -C "$d" branch --show-current 2>/dev/null)" ] && b=true || b=false
printf %s "$i" | jq -r --argjson default_branch "$b" '
def c(n): "\u001b[\(n)m\(.)\u001b[0m";
def bar: floor as $p | ($p / 10 | round) as $n | "\("█" * $n)\("░" * (10 - $n)) \($p)%";
def limit(f): "\(.used_percentage | bar) \("↻\(.resets_at | strflocaltime(f))" | c(2))";
def tilde: sub("^" + env.HOME; "~");
( if $default_branch then
    [ "ctx \(.context_window.used_percentage // empty | bar)",
      (.prompt_cache // empty |
        "cache hit \(.hit_ratio * 100 | floor)%",
        "miss \(.misses)",
        "exp \(.expires_at // empty | strflocaltime("%H:%M"))") ],
    [ "limit 5h \(.rate_limits.five_hour // empty | limit("%H:%M"))",
      "7d \(.rate_limits.seven_day // empty | limit("%m/%d(%a) %H:%M"))" ]
  else empty end,
  [ "\(.workspace.project_dir | tilde) \("→ \(.workspace.current_dir | tilde)" | c(2))",
    "\("+\(.cost.total_lines_added)" | c(32)) \("-\(.cost.total_lines_removed)" | c(31))" ]
) | join(" · " | c(2))'
