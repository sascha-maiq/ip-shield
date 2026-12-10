#!/usr/bin/env bash
# ============================================================
# IP-SHIELD: per-author coverage
# ============================================================
# Shows, per commit author, how many commits carry an authorship
# record ([HUMAN] + [IP-SCORE]) and how many carry an AI trailer
# (Co-Authored-By: <AI model>). The gap to watch: commits that
# disclose AI use but record no human decision. They prove the AI
# part and leave the human part unproven.
#
# Usage:
#   ./ip-coverage.sh                       # current branch, last 90 days
#   ./ip-coverage.sh --since 2026-01-01
#   ./ip-coverage.sh --ref origin/main --since 2026-01-01
#
# Reads git only. Counts non-merge commits. On squash-merge repos a
# squash commit counts as tagged when any of its folded messages
# carries the record. A record that exists only in a PR description
# is not in git and is not counted. AI use is detected from known
# agent names in Co-Authored-By trailers; an agent that leaves no
# trailer is invisible here.
# ============================================================

set -eu

REF="HEAD"
SINCE="90 days ago"

while [ $# -gt 0 ]; do
  case "$1" in
    --ref)   REF="$2"; shift 2 ;;
    --since) SINCE="$2"; shift 2 ;;
    --help|-h)
      sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

git rev-parse --git-dir >/dev/null 2>&1 || { echo "Not a git repository." >&2; exit 2; }
git rev-parse --verify --quiet "$REF^{commit}" >/dev/null || { echo "Ref not found: $REF" >&2; exit 2; }

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT

git log "$REF" --no-merges --since="$SINCE" --format='%x1e%an%x1f%B' |
awk '
BEGIN { RS = "\036"; FS = "\037" }
NR > 1 {
  a = $1; body = $2
  n[a]++
  if (body ~ /\[HUMAN\]/ && body ~ /\[IP-SCORE\]/) rec[a]++
  low = tolower(body)
  if (low ~ /co-authored-by:[^\n]*(claude|copilot|cursoragent|cursor agent|codex|chatgpt|gpt-[0-9]|gemini|devin|aider|google-labs-jules|@anthropic\.com|@openai\.com)/ || low ~ /generated with \[?claude/) {
    ai[a]++
    if (!(body ~ /\[HUMAN\]/)) gap[a]++
  }
}
END {
  for (a in n) {
    printf "%d\t%-28s %7d %8d%% %8d%% %12d\n", n[a], substr(a, 1, 28), n[a], 100 * rec[a] / n[a], 100 * ai[a] / n[a], gap[a]
    tn += n[a]; tr += rec[a]; ta += ai[a]; tg += gap[a]
  }
  if (tn > 0) printf "0\t%-28s %7d %8d%% %8d%% %12d\n", "TOTAL", tn, 100 * tr / tn, 100 * ta / tn, tg
}' > "$TMP"

printf "%-28s %7s %9s %9s %12s\n" "author" "commits" "record" "AI used" "AI no record"
sort -t "$(printf '\t')" -k1 -n -r "$TMP" | cut -f2-
