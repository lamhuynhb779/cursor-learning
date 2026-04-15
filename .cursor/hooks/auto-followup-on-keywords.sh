#!/usr/bin/env bash
set -euo pipefail

input="$(cat)"
mkdir -p ".cursor/logs"
debug_log=".cursor/logs/stop-debug.log"
last_text_file=".cursor/logs/last-agent-response.txt"
last_text=""
if [[ -f "$last_text_file" ]]; then
  last_text="$(cat "$last_text_file")"
fi

has_trigger="$(
  printf '%s' "$input" | python3 -c '
import json
import sys

def walk(node):
    if isinstance(node, str):
        yield node
    elif isinstance(node, dict):
        for v in node.values():
            yield from walk(v)
    elif isinstance(node, list):
        for v in node:
            yield from walk(v)

raw = sys.stdin.read()
try:
    payload = json.loads(raw)
    text = "\n".join(walk(payload))
except Exception:
    text = raw

lower = text.lower()
keywords = [
    "tiếp tục",
    "tiếp vòng",
    "tiếp",
    "tiep tuc",
    "tiep vong",
    "tiep",
]
print("1" if any(k in lower for k in keywords) else "0")
'
)"

has_trigger_from_last="$(
  printf '%s' "$last_text" | python3 -c '
import sys
lower = sys.stdin.read().lower()
keywords = [
    "tiếp tục",
    "tiếp vòng",
    "tiếp",
    "tiep tuc",
    "tiep vong",
    "tiep",
]
print("1" if any(k in lower for k in keywords) else "0")
'
)"

{
  printf -- '--- %s ---\n' "$(date -Is)"
  printf 'has_trigger=%s\n' "$has_trigger"
  printf 'has_trigger_from_last=%s\n' "$has_trigger_from_last"
  printf '%s\n' "$input"
} >> "$debug_log"

if [[ "$has_trigger" == "1" || "$has_trigger_from_last" == "1" ]]; then
  printf '%s\n' '{"followup_message":"xin chào"}'
  exit 0
fi

printf '%s\n' '{}'
