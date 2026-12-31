# homebrew-xsay

Homebrew tap for [xsay](https://github.com/serglav/xsay) **v3.6.1** — project-aware macOS TTS CLI with voice profiles, inline sound effects, and AI agent integration.

## Install

```bash
brew install serglav/xsay/xsay
```

Or add the tap first:

```bash
brew tap serglav/xsay
brew install xsay
```

## Update

```bash
brew upgrade xsay
```

## Quick start

```bash
xsay "The tests passed. The build is ready."
xsay --help
xsay --list-voices
```

Omit the prefix for everyday speech. Punctuation handles most pauses. Use a voice flag only when you want another speaker. Run `xsay --context` for agent guidance or `xsay --afk` for updates while away.

## Maintaining this tap

The formula installs the archive named in `Formula/xsay.rb`. Match its version, checksum and test to the published release. Check the installed command with `xsay --version`. Changes in the source checkout reach Homebrew users only after a release and formula update.

Keep local `.xsay` settings and `loom/xsay/` speech logs private.

## Uninstall

```bash
brew uninstall xsay
```

## More

See the [full documentation](https://github.com/serglav/xsay) for voice profiles, sound effects, configuration, and Claude Code integration.
