#!/usr/bin/env bash
set -uo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-${TMPDIR:-/tmp}}"

for tool in nix devenv; do
	if ! command -v "$tool" >/dev/null; then
		echo "$tool is not installed. .github/workflows/ci.yml shows how CI gets it."
		exit 1
	fi
done

failed=()

report() {
	if [ "$2" -eq 0 ]; then
		echo "PASS $1"
	else
		printf 'FAIL %s\n%s\n' "$1" "$3"
		failed+=("$1")
	fi
}

output=$(git ls-files --others --exclude-standard 2>&1) && [ -z "$output" ]
report "no untracked files (Nix and the hooks skip them)" $? "$output"

output=$(devenv tasks run --mode single devenv:files 2>&1 &&
	devenv tasks run --mode single devenv:git-hooks:run 2>&1)
report "git hooks" $? "$output"

output=$(nix flake check 2>&1)
report "nix flake check" $? "$output"

output=$(nix eval ./tests#modulesLoad --override-input opt-out . 2>&1)
report "modules load in Home Manager, NixOS and nix-darwin" $? "$output"

[ ${#failed[@]} -eq 0 ] && exit 0
printf '\nfailed: %s' "${failed[@]}"
echo
exit 1
