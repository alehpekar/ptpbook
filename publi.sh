#!/usr/bin/env bash
# The deploy script from the back cover of "Prompt to Production".
# It does not publish anything. That part already happened.
set -euo pipefail

if [[ "${1:-}" != "--isbn" ]]; then
  echo "usage: ./publi.sh --isbn" >&2
  exit 64
fi

if [[ -t 1 ]]; then
  info=$'\e[38;5;147m[INFO]\e[0m' warn=$'\e[38;5;221m[WARN]\e[0m'
else
  info='[INFO]' warn='[WARN]'
fi

log() { echo "$info $1"; sleep 0.4; }

log "loading manuscript: 18 chapters, 2 appendices"
log "terraform plan: 1 to add, 0 to change, 0 to destroy"
log "hallucination check: passed (a human read the diff)"
log "isbn=9798187781195 format=paperback status=200"
log "isbn=9798187789016 format=hardcover status=200"
echo "$warn no rollback on paper · exit 0"
