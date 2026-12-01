cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5298"
  sha256 arm:   "5029317d473b14146083ceeeea5d6ec164c56063fcd01c1ebda74cfc9b9f8143",
         intel: "cf1fa210b784900c864984fa7322bd35c0bcb1dbc6936cfeb693a357d0858566"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
