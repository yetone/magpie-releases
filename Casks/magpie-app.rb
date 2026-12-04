cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5607"
  sha256 arm:   "58c82fc096c1b4211bb7301e28dd545c295e46ce77251d38ef05276513bdfdde",
         intel: "0a455aef563c3c04dc25714056960a7b72268fdc6c5fddee2faa51f933dabc7e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
