# hyperb1iss Homebrew Tap

Custom Homebrew formulae from [hyperb1iss](https://github.com/hyperb1iss).

## Installation

```bash
brew tap hyperb1iss/tap
```

## Available Formulae

### blocksd

ROLI Blocks device discovery, keepalive, and control on macOS. Includes the web dashboard and uses CoreMIDI.

```bash
brew install blocksd
blocksd run
```

After stopping the foreground process, run `blocksd install` to start at login. Repeat that command after upgrades to refresh the LaunchAgent. Before removing the package, run `blocksd uninstall`. Service commands do not need sudo.

Learn more: [github.com/hyperb1iss/blocksd](https://github.com/hyperb1iss/blocksd)

### git-iris

AI-powered Git workflow assistant with intelligent commit messages, code reviews, changelogs, and release notes.

```bash
brew install git-iris
```

Learn more: [github.com/hyperb1iss/git-iris](https://github.com/hyperb1iss/git-iris)

### htop-silkcircuit

Upstream [htop](https://htop.dev) with one extra color scheme, SilkCircuit Neon. It installs the same `htop` binary as the Homebrew core formula, so if you have that one, unlink it first.

```bash
brew unlink htop
brew install hyperb1iss/tap/htop-silkcircuit
```

Press F2, open Colors, and choose SilkCircuit Neon. The palette needs a 256-color terminal and falls back to plain ANSI colors on anything smaller.

Learn more: [github.com/hyperb1iss/silkcircuit](https://github.com/hyperb1iss/silkcircuit)

### silkprint

Terminal reader for Markdown, PDFs, books, and more, in 40 themes. It also makes typeset PDFs of them.

```bash
brew install hyperb1iss/tap/silkprint
sp README.md
```

Learn more: [github.com/hyperb1iss/silkprint](https://github.com/hyperb1iss/silkprint)
