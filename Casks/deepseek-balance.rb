cask "deepseek-balance" do
  version "1.0.2"
  sha256 "f18b78fc0a8a94439d9af29cbad43a20b7adade64483cf150c50b2c4bef9d54e"

  url "https://github.com/kmaryanski/deepseek-balance-releases/releases/download/v#{version}/DeepSeekBalance-#{version}.zip"
  name "DeepSeek API Balance"
  desc "Menu bar app that monitors your DeepSeek API balance"
  homepage "https://github.com/kmaryanski/deepseek-balance-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "DeepSeekBalance.app"

  uninstall quit: "com.kmaryanski.deepseekapibalance2"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DeepSeekBalance.app"]
  end

  caveats <<~EOS
    DeepSeek API Balance is ad-hoc signed and not notarized. This cask clears the
    quarantine flag so it launches without a Gatekeeper prompt. If macOS still blocks
    it, allow DeepSeekBalance in System Settings -> Privacy & Security -> Open Anyway.
    Homebrew 7 also needs this tap trusted once: brew trust kmaryanski/tap
  EOS

  zap trash: [
    "~/Library/Application Support/DeepSeekBalance",
    "~/Library/Caches/com.kmaryanski.deepseekapibalance2",
    "~/Library/HTTPStorages/com.kmaryanski.deepseekapibalance2",
    "~/Library/Preferences/com.kmaryanski.deepseekapibalance2.plist",
    "~/Library/Saved Application State/com.kmaryanski.deepseekapibalance2.savedState",
    "~/Library/Caches/com.kmaryanski.deepseekapibalance",
    "~/Library/HTTPStorages/com.kmaryanski.deepseekapibalance",
    "~/Library/Preferences/com.kmaryanski.deepseekapibalance.plist",
    "~/Library/Saved Application State/com.kmaryanski.deepseekapibalance.savedState",
  ]
end
