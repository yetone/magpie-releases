cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5183"
  sha256 arm:   "573f55fd4df92efd1de395c7c8712347d32d2985a954411367660c06475c0b41",
         intel: "ee40682bc7ffe322f4024079c795e5df5b904b7132568a4514329ef28594e574"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
