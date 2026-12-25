cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7615"
  sha256 arm:   "6655cd7fb0156a6c8b9ac0a106618efe41fd2a91ebe95f8e8d50718e4ae53947",
         intel: "9dadbf396945f9e8aaccd4b707123af60f2f3ef057a2d1b364ac59af93f7287d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
