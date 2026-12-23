---
name: add-tool
description: Researches how a tool's telemetry is turned off and records it in tools/. Use when asked to add, investigate or re-check a tool, or to handle a "New opt-out" issue. Takes a GitHub issue number or a tool name.
---

# Add tool

`CLAUDE.md` says which tools qualify and which file each one gets.

1. **Identify the tool** in $ARGUMENTS. For an issue number, read the issue for the tool's name and links. In a cloud session `gh issue view` fails, so use `gh api repos/adampie/opt-out/issues/<number>`.

2. **Look for an existing file** in `tools/`, with and without the `_` prefix.

3. **Research it** in its official documentation and source repository. Finish with a URL that names the variable, or one that shows there is none. That URL becomes `documentation`, so research without one is not finished.

4. **Create the file** from the matching template in `tools/README.md`. `flake.nix` asserts every key, so keep `commands` and `config` even when empty.

   - `description` covers this tool only, with no other tools or ecosystems.
   - `homepage` is the tool's own repository.
   - `documentation` is the page that proves the opt-out. Link source code only where no public page exists.
   - `lastChecked` is today, as `YYYY-MM-DD`.
   - `hasTelemetry` is `false` only once the absence is confirmed. A tool with a command or config opt-out has telemetry.

   Do not add comments that repeat the metadata.

5. **Check it.** The first run rewrites the README tables, and fails because it changed a file. The second must pass.

   ```bash
   git add tools/<file>.nix
   scripts/check.sh
   git add tools/<file>.nix README.md
   scripts/check.sh
   ```

   If the file has no `_` prefix, follow the verify skill too.

6. **Open a pull request** from a branch named `add-tool/<toolname>`, assigned to `adampie`. Commit as `Add <toolname> telemetry opt-out`. If the work came from an issue, put `Closes #<number>` in the body. In a cloud session `gh pr create` fails, so use the built-in GitHub tools.
