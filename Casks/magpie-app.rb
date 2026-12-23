cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7276"
  sha256 arm:   "862de8929fabd65fe82b9463480f114ecb10abc91c3cb7d6401edb1aa95caf70",
         intel: "f41832bd5fa538a824e07d2b208f923f8c9757d4003ec8c9c5fd009dd6ea18a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
