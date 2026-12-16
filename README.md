# Scoplen Homebrew tap

Use the [Scoplen SSH workspace](https://scoplen.com/) from a terminal on
Apple silicon or Intel Macs. The [formula](Formula/sssh.rb) installs the
[standalone sssh command](https://github.com/scoplen/sssh) from a prebuilt
release archive and verifies its SHA-256 digest. These preview archives have
no publisher signature or notarization. Follow your system's security policy.

## Check for an existing installation

The Scoplen desktop installer includes `sssh`. Run `type -a sssh` first.
If the command is already available, keep one installation on your PATH.
Leave any desktop-managed executable or symlink in place.

## Install

```sh
brew install scoplen/tap/sssh
sssh --version
brew test scoplen/tap/sssh
```

### Install by short name

On a fresh Homebrew installation the short name is unavailable. To use it
on Homebrew 6 or later, add the tap and trust just this formula once.

```sh
brew tap scoplen/tap
brew trust --formula scoplen/tap/sssh
```

Then install by name.

```sh
brew install sssh
```

Run `sssh workspace list` to discover available operations without signing in.
For profile selection, connection setup and command examples, see the
[CLI guide](https://github.com/scoplen/sssh#get-started).

## Upgrade

```sh
brew update
brew upgrade scoplen/tap/sssh
```

## Remove

```sh
brew uninstall scoplen/tap/sssh
brew untap scoplen/tap
```

This removes the Homebrew installation. Your desktop installation and
workspace data stay in place.

[Apache 2.0](LICENSE)
