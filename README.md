# homebrew-lotar

Custom Homebrew tap for the [Lotar](https://github.com/localtaskrepo/lotar), [autospec](https://github.com/localtaskrepo/autospec) and
[harnessmux](https://github.com/localtaskrepo/harnessmux) CLIs.

## Usage

```bash
brew tap localtaskrepo/lotar
brew trust localtaskrepo/lotar
brew install lotar
brew install autospec
brew install harnessmux
```

Homebrew 6 and newer refuse formulae from third-party taps until you trust them, so `brew trust` is
needed once per machine. Older Homebrew has no `brew trust` command; skip that line.

Homebrew downloads the prebuilt binary from the matching GitHub release and puts it on your PATH:

- lotar: macOS (Apple Silicon and Intel) and Linux (x64 and arm64, static builds that run on any
  distribution). Releases: [localtaskrepo/lotar](https://github.com/localtaskrepo/lotar/releases)
- autospec: macOS (Apple Silicon and Intel). Releases:
  [localtaskrepo/autospec](https://github.com/localtaskrepo/autospec/releases)
- harnessmux: macOS (Apple Silicon and Intel) and Linux (x64 and arm64, static builds). Releases:
  [localtaskrepo/harnessmux](https://github.com/localtaskrepo/harnessmux/releases)

Upgrade with `brew upgrade lotar`, `brew upgrade autospec` or `brew upgrade harnessmux`.

## Updating the Formulae

The lotar formulae are updated automatically: lotar's release workflow rewrites its files in `Formula/` with the new
version, URLs, and checksums and pushes the commit to `main`. Change them in lotar's `.github/workflows/release.yml`,
not here, or the next release overwrites the edit.

`Formula/autospec.rb` and `Formula/harnessmux.rb` are updated from here: `.github/workflows/autospec.yml` and
`.github/workflows/harnessmux.yml` look for a new stable release every 6 hours, check the archives against the
release's checksums, push the new version and checksums, and install it on the systems it supports. Start one by hand
with `gh workflow run autospec.yml` or `gh workflow run harnessmux.yml`. Other edits to those formulae stay.
