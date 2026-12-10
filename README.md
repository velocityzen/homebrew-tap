# velocityzen/tap

Homebrew casks.

```bash
brew install --cask velocityzen/tap/plays
```

- [Plays](https://github.com/velocityzen/Plays): video and audio player,
  Apple silicon, macOS 11+. It updates itself, so `brew upgrade` skips it
  unless `--greedy`.

## A new release

```bash
scripts/bump 0.7.1
brew style --cask Casks/plays.rb
git commit -S -am "plays 0.7.1"
git push
```
