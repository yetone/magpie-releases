cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7822"
  sha256 arm:   "fe69a77c18a97593ec948e23b2d10f82b968bb535f0bb3d18e47ae70c8af62be",
         intel: "66659c555eb9867349c587b1277992e8ff070a0a074c4cf971091c96598ce993"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
