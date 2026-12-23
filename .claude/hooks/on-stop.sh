#!/usr/bin/env bash

[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || exit 0

log=/tmp/opt-out-check.log
tries=/tmp/opt-out-check.tries

if "$(dirname "$0")/../../scripts/check.sh" >"$log" 2>&1 </dev/null; then
	rm -f "$tries"
	exit 0
fi

echo try >>"$tries"
if [ "$(wc -l <"$tries")" -gt 3 ]; then
	rm -f "$tries"
	echo '{"systemMessage": "scripts/check.sh is still failing after three tries, so this work is not ready to merge"}'
	exit 0
fi

{
	echo "scripts/check.sh failed:"
	tail -n 80 "$log" | tail -c 8000
	echo "Fix the cause. If a check is wrong or needs something out of reach, do not work around it. Say what is blocking."
} >&2
echo "Checks failed"
exit 2
