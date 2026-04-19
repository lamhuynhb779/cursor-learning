#!/usr/bin/env bash
set -euo pipefail

input="$(cat)"
mkdir -p ".cursor/logs"
log_file=".cursor/logs/agent-response.log"
last_text_file=".cursor/logs/last-agent-response.txt"

has_ok="$(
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

print("1" if "OK" in text else "0")
'
)"

last_text="$(
  printf '%s' "$input" | python3 -c '
import json
import sys

raw = sys.stdin.read()
try:
    payload = json.loads(raw)
    text = payload.get("text", "")
    if not isinstance(text, str):
        text = str(text)
except Exception:
    text = raw
print(text, end="")
'
)"

printf '%s' "$last_text" > "$last_text_file"

{
  printf -- '--- %s ---\n' "$(date -Is)"
  printf '%s\n' "$input"
  if [[ "$has_ok" == "1" ]]; then
    printf '%s\n' 'tôi đã thấy chứ OK'
  fi
} >> "$log_file"

printf '%s\n' '{}'
