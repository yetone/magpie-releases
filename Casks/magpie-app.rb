cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5067"
  sha256 arm:   "9d93ed40a2603554cdc568b5a49270a303c909a0da0621c77842753363ecf45a",
         intel: "c3dca07d81f05c0f404df59647a54c9ba2b79a8f9b6957d7a0b020aa766b0a6a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
