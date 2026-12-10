# velocityzen/tap

Homebrew casks and formulae for velocityzen's apps.

```bash
brew install --cask velocityzen/tap/plays
brew install --cask velocityzen/tap/wool
brew install --cask velocityzen/tap/archives
brew install velocityzen/tap/runners
```

- [Plays](https://github.com/velocityzen/Plays): video and audio player,
  Apple silicon, macOS 11+. It updates itself, so `brew upgrade` skips it
  unless `--greedy`.
- [Wool](https://github.com/velocityzen/Wool): locks the screen and keyboard
  while you clean them, macOS 26+.
- [Archives](https://github.com/velocityzen/Archives): archive extractor,
  macOS 26+. It updates itself, as Plays does.
- [Runners](https://github.com/velocityzen/Runners): every CI run still
  going, on the command line; Apple silicon with macOS 27+, and Linux.

## A new release

```bash
scripts/bump plays 0.7.1
brew style velocityzen/tap
git commit -S -am "plays 0.7.1"
git push
```
