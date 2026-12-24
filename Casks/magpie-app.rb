cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7459"
  sha256 arm:   "4c2230426f8597580785287522e640652d75ae2292df2ec96e858dca18e08c6c",
         intel: "4039c4e66f5a38951511818a678433814715b9333af73a6c87b957e49aebb0b2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
