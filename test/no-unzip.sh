#!/usr/bin/env bash
# Windows only: install.sh unpacks the zip with no unzip on PATH, as on GitHub's windows-2025-vs2026 image.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Each PATH directory that holds unzip is replaced by a copy without it.
path= n=0
IFS=: read -ra dirs <<< "$PATH"
for d in "${dirs[@]}"; do
  if [ -e "$d/unzip" ] || [ -e "$d/unzip.exe" ]; then
    n=$((n + 1)) && mkdir "$work/bin$n"
    for f in "$d"/*; do
      case ${f##*/} in unzip|unzip.exe) ;; *) ln "$f" "$work/bin$n/" 2> /dev/null || cp -pR "$f" "$work/bin$n/" ;; esac
    done
    d=$work/bin$n
  fi
  path+=${path:+:}$d
done
if PATH=$path command -v unzip; then echo "unzip is still on PATH"; exit 1; fi

q=$(PATH=$path ./install.sh --version 0.94.20261210 --dir "$work/pq")
[ "$q" = "$work/pq/q.exe" ]
echo "installed without unzip: $q"
