# homebrew-tap

The Homebrew tap `tonylea/tap`: one formula per tool in `Formula/<tool>.rb`, installed with `brew install tonylea/tap/<tool>`.

## Rules

- **Everything goes in by pull request, which the user merges.** The one exception is a tool's release: it pushes its formula's `url` and `sha256` straight to `main` with that tool's deploy key. Those two lines belong to the release; a pull request changes everything else in a formula.
- **A new formula spans three repos.** Here: the formula and its test. In the tool's repo: a release job that attaches an installable tarball and pushes the bump, as gtd-mcp's `homebrew-formula` job and `scripts/bumpHomebrewFormula.ts` do. In `homelab-platform`: the tool's own deploy key, in `terraform/github/modules/homebrew-tap`, which also declares this repo and its ruleset.
- **Every formula's `test do` checks what the formula itself does**, such as its command landing in `bin` as an executable. The tool's behaviour belongs to the tool's own tests, never to the tap's. `brew install` already checks `url` and `sha256`. Ask what broken formula the test would still pass.
- **`brew` checks run in CI**, on Ubuntu with the runner's Homebrew, against the pull request's checkout linked in as `tonylea/tap`: `brew style` and `brew audit --strict --online` in `linting`, `brew install` and `brew test` in `testing`. The owner's own Homebrew stays untouched.
- **Descriptions name the kind of thing, not the current list**, so the repo description, README and each formula's `desc` stay true as formulae come and go.
- **Reuse, never blindly copy.** A file from another repo can be the starting point, but every line taken from it is checked for this repo and kept only if it fits.
- **Commits follow commitlint's `config-conventional` types**, one type per change. A merge to `main` cuts a release when it holds a `feat`, `fix`, `perf` or `docs` commit. A tool's formula bump arrives as `feat(<tool>): <version>`, so it raises the tap's minor version at most. A major version comes only from a breaking change to this repo itself, never from a breaking change in a tool.
