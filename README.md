# LinkUp for macOS

Install the latest stable cask on Apple Silicon or Intel Macs running macOS 13 or later.

```sh
brew install --cask hootsworth/tap/linkup
```

To upgrade an existing installation, quit LinkUp and run

```sh
brew update
brew upgrade --cask --greedy hootsworth/tap/linkup
```

GitHub Actions checks [LinkUp releases](https://github.com/Hootsworth/LinkUp/releases/latest) every six hours. Maintainers can also run **Refresh LinkUp stable cask** manually. The workflow checks both Mac installers against SHA256SUMS and GitHub's asset digests before committing a new version. Homebrew verifies the selected download during installation.

See the [LinkUp website](https://linkup.singulr.tech/) for release notes, setup and other platforms.
