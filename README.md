# velocityzen/tap

Homebrew casks and formulae for velocityzen's apps. For Nix, the same apps are in [velocityzen/nix](https://github.com/velocityzen/nix).

## Contents

- [Plays](#plays)
- [Wool](#wool)
- [Archives](#archives)
- [Runners](#runners)
- [App Stores](#app-stores)
- [Files](#files)
- [A new release](#a-new-release)

## Plays

<img src="https://raw.githubusercontent.com/velocityzen/Plays/main/docs/images/icon.png" width="96" alt="Plays">

[Plays](https://github.com/velocityzen/Plays) is a video and audio player that plays many files at once, side by side.

```bash
brew install --cask velocityzen/tap/plays
```

For Apple silicon with macOS 11 or later. Plays updates itself, so `brew upgrade` skips it unless you add `--greedy`.

## Wool

<img src="https://raw.githubusercontent.com/velocityzen/Wool/main/docs/images/icon.png" width="96" alt="Wool">

[Wool](https://github.com/velocityzen/Wool) is a menu bar app that locks your screen and keyboard while you clean them.

```bash
brew install --cask velocityzen/tap/wool
```

For macOS 26 or later. Wool updates itself, so `brew upgrade` skips it unless you add `--greedy`.

## Archives

<img src="https://raw.githubusercontent.com/velocityzen/Archives/main/docs/images/icon.png" width="96" alt="Archives">

[Archives](https://github.com/velocityzen/Archives) is an app that extracts ZIP, 7-Zip, RAR, TAR and other archives with the macOS libarchive library.

```bash
brew install --cask velocityzen/tap/archives
```

For macOS 26 or later. Archives updates itself, so `brew upgrade` skips it unless you add `--greedy`.

## Runners

<img src="docs/images/runners.svg" width="96" alt="Runners">

[Runners](https://github.com/velocityzen/Runners) is a command line tool that shows each active CI run, with its jobs and runners.

```bash
brew install velocityzen/tap/runners
```

For Apple silicon with macOS 27 or later, and for Linux.

## App Stores

<img src="docs/images/appstores.svg" width="96" alt="App Stores">

[App Stores](https://github.com/velocityzen/appstores) is a command line tool that shows the releases, downloads, crashes and reviews of all your App Store apps.

```bash
brew install velocityzen/tap/appstores
```

For Apple silicon with macOS 27 or later, and for Linux.

## Files

<img src="docs/images/files.svg" width="96" alt="Files">

[Files](https://github.com/velocityzen/files) is a command line tool that compares, copies and syncs folders, and sorts photos, music and videos by their tags.

```bash
brew install velocityzen/tap/files
```

For Apple silicon with macOS 27 or later, and for Linux.

## A new release

Each day, the Bump workflow points each cask and formula at the newest release of its app, and commits each change. To bump at once, run the workflow by hand: Actions → Bump → Run workflow. You can also bump on your Mac:

```bash
scripts/bump plays 0.7.1
brew style velocityzen/tap
git commit -S -am "plays 0.7.1"
git push
```
