# Homebrew tap

**macOS only.**

| Formula | Description |
|---|---|
| `jtdict` | [dict-cli](https://github.com/jurassicteddy/dict-cli): command-line interface for macOS Dictionary.app. Installs the `jtdict` command. |

## Install

Needs Xcode.

```sh
brew install jurassicteddy/tap/jtdict
```

## Update and uninstall

```sh
brew update && brew upgrade jtdict
brew uninstall jtdict
brew untap jurassicteddy/tap
```

## Releasing a new version

In `Formula/jtdict.rb`, set `tag` and `revision` to the new release of
`dict-cli`, then commit and push.
