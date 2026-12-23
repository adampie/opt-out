# opt-out

A merge to `main` is the release. Consumers import this flake straight from there, and every login shell they open loads `variables`.

## Checks

- Run `scripts/check.sh` before committing, because CI runs the same script. `nix flake check` alone never looks at the `_` files in `tools/`.
- Follow `.claude/skills/verify/SKILL.md` after changing `flake.nix` or `tools/`. The script loads the modules, but only the skill opens a shell and shows what a merge would change for consumers.
- `git add` new files before running anything. Nix and the hooks skip untracked files, and the script fails on them.

## What gets a file

The add-tool skill has the steps for a new tool.

- `tools/<name>.nix` is only for a tool with an environment variable that turns off its telemetry, analytics or crash reporting. The modules cannot set anything else.
- Every other tool that was investigated gets `tools/_<name>.nix`, even when it has no telemetry or no opt-out. Those files feed the README tables and save repeating the research.
- Turning off an update check is not a telemetry opt-out, even if the check sends system details. Objective Development's apps do that and still count as having no telemetry. Explain it in a comment above `hasTelemetry`, so the next investigation reaches the same answer.
- Check each variable name against the tool's official documentation. A wrong name fails silently.

## Limits

- Adam merges. Never merge a pull request or push to `main`, because consumers may pull it before it can be reverted.
- Never discard uncommitted work, because nothing can bring it back.
- Keep secrets and personal details out of files, commits and pull requests. The repository is public.
- `scripts/check.sh`, `tests/`, `devenv.nix`, `.github/` and `.claude/` decide what passes, so change them only when that is the task. If a check is wrong or blocks the work, stop and say so.
- Add lint tools to `devenv.nix` and test inputs to `tests/flake.nix`, never to `flake.nix`. Its inputs end up in every consumer's lock file.
- CI pins its own devenv release in `.github/workflows/ci.yml`. Bump it when the local one moves.
