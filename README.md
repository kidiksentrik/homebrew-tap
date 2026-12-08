# Homebrew Tap for Calendar-On-Demand

Official Homebrew Tap for [Calendar-On-Demand](https://cal-ondemand.com/) — an always-on desktop Google Calendar & Google Tasks widget for macOS.

## Install

```bash
brew tap kidiksentrik/tap
brew install --cask kidiksentrik/tap/cal-ondemand
```

> If Homebrew 7 prompts that the tap is untrusted, run `brew trust kidiksentrik/tap` once and retry.
> Gatekeeper quarantine removal (`xattr -cr`) is handled automatically during installation and upgrades.

## Update

```bash
brew update && brew upgrade --cask cal-ondemand
```

## Uninstall

```bash
brew uninstall --cask cal-ondemand
```

To also remove local settings and cached data:

```bash
brew uninstall --cask --zap cal-ondemand
```
