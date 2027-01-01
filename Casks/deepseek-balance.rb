cask "deepseek-balance" do
  version "1.0.0"
  sha256 "031a4aa3bbfea2679dbf4bf41d53229b12e32cb84ca911627f8950b45ef2d43b"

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

  uninstall quit: "com.kmaryanski.deepseekapibalance"

  zap trash: [
    "~/Library/Application Support/DeepSeekBalance",
    "~/Library/Caches/com.kmaryanski.deepseekapibalance",
    "~/Library/HTTPStorages/com.kmaryanski.deepseekapibalance",
    "~/Library/Preferences/com.kmaryanski.deepseekapibalance.plist",
    "~/Library/Saved Application State/com.kmaryanski.deepseekapibalance.savedState",
  ]
end
