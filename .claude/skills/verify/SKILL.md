---
name: verify
description: Checks that the opt-outs reach a real login shell on each platform, and shows what a merge would change for consumers. Use after changing flake.nix or a file in tools/, before calling the work done.
---

# Verify the modules

People use this flake by importing a module and opening a shell. `scripts/check.sh` loads the modules but never opens a shell, and it cannot tell an intended change from a mistake.

1. Load each platform's login file in an empty shell, and list the variables that did not arrive:

   ```bash
   out=$(mktemp -d "${TMPDIR:-/tmp}/verify.XXXXXX")
   nix eval --json .#variables >"$out/want.json"
   for target in homeManager nixos darwin; do
     nix eval --raw ./tests#loginFiles.$target --override-input opt-out . >"$out/$target.sh"
     env -i sh -c '. "$1"; "$2" -n env' sh "$out/$target.sh" "$(command -v jq)" >"$out/shell.json"
     jq -nr --arg target $target --slurpfile want "$out/want.json" --slurpfile shell "$out/shell.json" \
       '$want[0] | to_entries | map(select(.value != $shell[0][.key]).key) | "\($target): \(length) missing or wrong \(.)"'
   done
   ```

   Every platform must report 0.

2. Compare the tools with the ones consumers get today:

   ```bash
   nix eval --json "git+file://$PWD?ref=origin/main&shallow=1#tools" | jq -S . >"${TMPDIR:-/tmp}/old.json"
   nix eval --json .#tools | jq -S . >"${TMPDIR:-/tmp}/new.json"
   diff "${TMPDIR:-/tmp}/old.json" "${TMPDIR:-/tmp}/new.json"
   ```

   Only the intended names and variables may differ. A tool that is renamed or removed breaks every configuration that imports its module by name.

3. If the change touches `validateTool`, show one tool file it refuses and one it accepts.

Give the result in the pull request's line on what was verified.
