# homebrew-tap

The Homebrew tap `tonylea/tap`: one formula per tool in `Formula/<tool>.rb`, installed with `brew install tonylea/tap/<tool>`.

## Rules

- **Everything goes in by pull request, which the user merges.** The one exception is a tool's release: it pushes its formula's `url` and `sha256` straight to `main` with that tool's deploy key.
- **Commits follow commitlint's `config-conventional` types**, one type per change. A merge to `main` cuts a release when it holds a `feat`, `fix`, `perf` or `docs` commit. A tool's formula bump arrives as `feat(<tool>): <version>`, so it raises the tap's minor version at most. A major version comes only from a breaking change to this repo itself, never from a breaking change in a tool.
- **Reuse, never blindly copy.** A file from another repo can be the starting point, but every line taken from it is checked for this repo and kept only if it fits.

## Docs

Read a doc only when the task itself is in its area. Any other task leaves it unread, however relevant it looks.

- `docs/adding-a-formula.md`: only when adding a formula or changing a description.
- `docs/testing.md`: only when writing or changing a formula's test, or changing CI.
