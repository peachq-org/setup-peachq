#!/usr/bin/env bash
# After the action with args "-classic it's": plain q is a shim appending them after the caller's arguments; QCMD is not.
set -euxo pipefail
cd "$(dirname "$0")"
[ "$(command -v q)" != "$PEACHQ_Q" ] && [ "$QCMD" = "$PEACHQ_Q" ]
diff <(printf '%s\n' '"xx"' '"-y"' "\"it's\"" a - 1 2) <(: | q args.q xx -y | tr -d '\r')
out=$("$QCMD" args.q xx < /dev/null | tr -d '\r')
[ "${out%%$'\n'*}" = '"xx"' ]
[ "${out#*it\'s}" = "$out" ]
echo 'show ([] a:1 2)' | q | tr -d '\r' | grep -x -- -
