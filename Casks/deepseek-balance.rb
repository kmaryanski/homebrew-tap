cask "deepseek-balance" do
  version "1.0.0"
  sha256 "7e83aab7908e7a66fb232e807d0be6a7fa94f22d6cf7e26df0d94c2ff3f1376a"

  url "https://github.com/kmaryanski/deepseek-balance-releases/releases/download/v#{version}/DeepSeekBalance-#{version}.zip",
      verified: "github.com/kmaryanski/deepseek-balance-releases/"
  name "DeepSeek API Balance"
  desc "Menu bar app that monitors your DeepSeek API balance"
  homepage "https://github.com/kmaryanski/deepseek-balance-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "DeepSeekBalance.app"

  uninstall quit: "com.kmaryanski.deepseekapibalance"

  zap trash: [
    "~/Library/Application Support/DeepSeekBalance",
    "~/Library/Caches/com.kmaryanski.deepseekapibalance",
    "~/Library/HTTPStorages/com.kmaryanski.deepseekapibalance",
    "~/Library/Preferences/com.kmaryanski.deepseekapibalance.plist",
    "~/Library/Saved Application State/com.kmaryanski.deepseekapibalance.savedState",
  ]
end
