# Adding a formula

A new formula spans three repos:

- **Here:** `Formula/<tool>.rb` and its `test do`, tested as [testing.md](testing.md) describes.
- **In the tool's repo:** a release job that attaches an installable tarball to each release and pushes the formula's new `url` and `sha256` to this repo's `main` as `feat(<tool>): <version>`. gtd-mcp's `homebrew-formula` job in `.github/workflows/versioning.yml`, with `scripts/bumpHomebrewFormula.ts`, is the working example.
- **In `homelab-platform`:** the tool's own write deploy key on this repo, with its private half stored as a secret in the tool's repo, in `terraform/github/modules/homebrew-tap`. That module also declares this repo, its ruleset and its release key.

The formula's first `url` and `sha256` come in by pull request; every later version arrives from the tool's release.

## Descriptions

The repo description, the README and each formula's `desc` name the kind of thing, not the current list, so they stay true as formulae come and go.
