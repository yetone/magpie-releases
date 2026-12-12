cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6278"
  sha256 arm:   "c8c66328e1d9c785658c68d9af172e7f7ea6df03d55be064f932e1c67c54b743",
         intel: "01e64d3532d959ef3e637fcdc89f7b330d7d7358bc0f17f4212c7aeb8cf7967e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
