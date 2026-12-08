cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5972"
  sha256 arm:   "4abcef0fc07a6c2455c6d6b916f83add68b79d4026ee11baa437cb2869f86003",
         intel: "24dd9095162a432c03553b7ff374e0f49e1f43a99c54de82661cd6f1dd0f769d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
