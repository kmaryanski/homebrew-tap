# kmaryanski's Homebrew tap

## DeepSeek API Balance

```sh
brew tap kmaryanski/tap
brew trust kmaryanski/tap
brew install --cask deepseek-balance
```

Menu bar app that monitors your DeepSeek API balance. macOS 13+, Apple Silicon.

Homebrew 7 asks you to trust third-party taps once. The app is ad-hoc signed and not notarized;
the cask clears the quarantine flag after installation, so it launches without a Gatekeeper prompt.
If macOS still blocks it, allow DeepSeekBalance in **System Settings → Privacy & Security**.

```sh
brew upgrade --cask deepseek-balance    # update
brew uninstall --cask deepseek-balance  # remove the app (config stays)
brew uninstall --zap --cask deepseek-balance  # also remove the local config and API key
```

The source is private; release downloads are hosted in
[kmaryanski/deepseek-balance-releases](https://github.com/kmaryanski/deepseek-balance-releases).

Unofficial personal project; not affiliated with or endorsed by DeepSeek.
