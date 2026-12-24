# Testing

## What a formula's test covers

A formula's `test do` checks what the formula itself does, such as its command landing in `bin` as an executable. The tool's behaviour belongs to the tool's own tests, never to the tap's. `brew install` already checks `url` and `sha256`: it refuses a tarball whose checksum doesn't match.

Every test must be able to fail. Ask what broken formula it would still pass.

## Where the checks run

The `brew` checks run in CI, on Ubuntu with the runner's Homebrew, against the pull request's checkout linked in and trusted as `tonylea/tap`:

- `linting`: `brew style` and `brew audit --strict --online`.
- `testing`: `brew install` and `brew test` for each formula.

The owner's own Homebrew stays untouched.
