cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6128"
  sha256 arm:   "0238641dc1e060a941b0bc7b1374eaa3c8d13adaf5435a0954e823db0a78b06e",
         intel: "599e2554565ce26881ed17fb2d56aa86471766cefba6b90a4e286ed132384d94"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
