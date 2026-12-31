# Change log

- 2026-12-31: Prepared Ethernet Wi-Fi Failover 0.2.0 with a deployment check and separate administrator updater. Homebrew does not install a privileged job or replace a running switcher.

- 2026-12-31: Replaced the redundant Big Sur minimum in the Blip AI and Dart casks with `depends_on :macos`. Application versions, downloads and checksums are unchanged.
- 2026-12-31: Added the Ethernet Wi-Fi Failover formula for macOS, pinned to the public MIT-licensed release v0.1.0. Documented installation, upgrades and the separate administrator deployment step.

- 2026-09-14: Removed the deprecated `verified:` URL argument from `happier`.
- 2026-09-14: Removed the unused `clicky` cask and its README and CI audit references.
- 2026-09-14: Removed the disabled Catalina dependency from `silverbullet` and deprecated `verified:` URL arguments from `cua-driver`, `dart`, `koofr`, `vial`, and `zerowork`.
- 2026-09-14: Added `depends_on :macos` to `silverbullet` after removing its Catalina-specific dependency.
