# Review guide

The worst bug here is a `variables` entry that runs code or turns telemetry back on, because every consumer's login shell loads it. A merge to `main` is the release, so nothing catches it later.

Important means:

- a variable name or value that the tool's `documentation` page does not state. A wrong name fails silently, so open the page and check
- a module in `flake.nix` that loses its name or sets a different option
- a change to `validateTool`, `scripts/check.sh`, `tests/`, `.github/` or `.claude/` that lets through something they refuse today
- a secret or personal detail, because this repository is public

Anything else is a Nit. Report at most five Nits per review.

Give a file and line as evidence for every finding. If the finding is about a tool, link the page that proves it too.

Do not report what `scripts/check.sh` already covers: formatting, linting, the shape of a tool file, conflicting values, and modules that do not load. Skip the generated tables in `README.md` and the lock files.
