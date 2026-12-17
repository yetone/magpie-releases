cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6650"
  sha256 arm:   "b959810ee0b6e18cd55a2d364fe54066f2c0b5f26dd174415fe16461bb9a7d1f",
         intel: "4f348e299bedf6ded1c4c8df26019101959b816242f932981e16c62316057756"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
