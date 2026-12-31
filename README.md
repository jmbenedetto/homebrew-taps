# JMB Homebrew Tap

Personal Homebrew formulae and casks for macOS.

## Usage

```sh
brew tap jmbenedetto/taps
brew install --cask jmbenedetto/taps/vial
```

In a Brewfile:

```ruby
tap "jmbenedetto/taps"
cask "jmbenedetto/taps/vial"
```

## Ethernet Wi-Fi Failover

This formula builds [Ethernet Wi-Fi Failover](https://github.com/jmbenedetto/ethernet-wifi-failover) from its public MIT-licensed release. It requires macOS Ventura or later and Apple Command Line Tools.

```sh
brew install jmbenedetto/taps/ethernet-wifi-failover
ethernet-wifi-failover --list
brew test jmbenedetto/taps/ethernet-wifi-failover
```

Use `brew upgrade jmbenedetto/taps/ethernet-wifi-failover` for new packaged versions. Monitor commands are read-only. The formula stages the switcher and updater in `libexec`, with launchd templates under `share/ethernet-wifi-failover` in its prefix.

For an existing system service, compare builds with `ethernet-wifi-failover deploy --check`. After the [one-time administrator setup](https://github.com/jmbenedetto/ethernet-wifi-failover#51-one-time-setup), run `ethernet-wifi-failover deploy` as the normal user. A changed switcher needs administrator approval and an independently verified SHA-256. Never run a Homebrew binary with sudo.

Installation and upgrades do not change network settings or start a privileged service. For active use, follow the [deployment instructions](https://github.com/jmbenedetto/ethernet-wifi-failover#4-supervised-use) to deploy a verified, root-owned copy. Keep the machine-specific configuration outside the Cellar. Do not point a root LaunchDaemon at a user-writable Homebrew executable.

## Casks

- `blip-ai`
- `cua-driver`
- `dart`
- `happier`
- `koofr`
- `silverbullet`
- `vial`
- `zerowork`

These casks automate downloads from the applications' official distribution channels. They do not constitute an independent security endorsement. In particular, upstream Vial 0.7.5 is unsigned and fails macOS Gatekeeper.

## Contributions

This is a personal tap. Pull requests from accounts other than `@jmbenedetto` are automatically closed.
