cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5878"
  sha256 arm:   "6dd913e21f0b88513dc184929ccbf89e460b835923c0ce4607a5d45a846f3107",
         intel: "aaebc6cb0a3583a9def3816b2d0b465cb2a434bf63d085bd8a94e0ba2dd83e40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
