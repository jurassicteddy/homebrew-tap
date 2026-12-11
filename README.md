# Homebrew tap

**macOS only.**

| Formula | Description |
|---|---|
| `jtdict` | [dict-cli](https://github.com/jurassicteddy/dict-cli): command-line interface for macOS Dictionary.app. Installs the `dict` command. |

## Install

Needs Xcode. While the repositories are private, git on your Mac must be signed
in to a GitHub account that can read them.

```sh
brew tap jurassicteddy/tap https://github.com/jurassicteddy/homebrew-tap.git
brew install jurassicteddy/tap/jtdict
```

`jtdict` cannot be installed together with Homebrew's `dict` formula, because
both provide a `dict` command.

## Update and uninstall

```sh
brew update && brew upgrade jtdict
brew uninstall jtdict
brew untap jurassicteddy/tap
```

## Releasing a new version

In `Formula/jtdict.rb`, set `revision` to the new commit of `dict-cli` and
`version` to match `Sources/DictCore/Version.swift`, then commit and push.
