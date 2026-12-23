#!/usr/bin/env sh
set -eu
src="${1:?rule file path required}"
[ -r "$src" ] || { printf 'unreadable: %s\n' "$src" >&2; exit 2; }
uniq "$src" | grep -Eq '^(allow|deny|reject) ' || {
  printf 'invalid ufw rule in %s\n' "$src" >&2
  exit 1
}