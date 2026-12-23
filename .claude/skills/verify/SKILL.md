---
name: verify
description: Checks that the opt-outs reach a real login shell, by loading the Home Manager, NixOS and nix-darwin modules the way a consumer does. Use after changing flake.nix or a file in tools/, before calling the work done.
---

# Verify the modules

People use this flake by importing a module and opening a shell. `scripts/check.sh` never does that, so a mistyped option in `flake.nix` passes it.

1. Evaluate a configuration for each platform, load its login file in an empty shell, and list the variables that did not arrive:

   ```bash
   out=$(mktemp -d "${TMPDIR:-/tmp}/verify.XXXXXX")
   nix eval --json .#variables >"$out/want.json"
   for target in homeManager nixos darwin; do
     nix eval --raw --impure --file .claude/skills/verify/consumer.nix $target >"$out/$target.sh"
     env -i sh -c '. "$1"; "$2" -n env' sh "$out/$target.sh" "$(command -v jq)" >"$out/shell.json"
     jq -nr --arg target $target --slurpfile want "$out/want.json" --slurpfile shell "$out/shell.json" \
       '$want[0] | to_entries | map(select(.value != $shell[0][.key]).key) | "\($target): \(length) missing or wrong \(.)"'
   done
   ```

   Every platform must report 0. The first run downloads two copies of nixpkgs.

2. Compare the variables with the ones consumers get today. Only the intended ones may differ:

   ```bash
   nix eval --json "git+file://$PWD?ref=origin/main&shallow=1#variables" | jq -S . >"${TMPDIR:-/tmp}/old.json"
   nix eval --json .#variables | jq -S . >"${TMPDIR:-/tmp}/new.json"
   diff "${TMPDIR:-/tmp}/old.json" "${TMPDIR:-/tmp}/new.json"
   ```

3. If the change touches `validateTool`, show one tool file it refuses and one it accepts.

Give the result in the pull request's line on what was verified.
