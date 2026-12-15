cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6579"
  sha256 arm:   "e4b11c789ad6e6e18fecdc21925fb7c92e8778d5f408fd59231e1d4ccc80be3e",
         intel: "61172d4d85cd2bbe1cdd5e325ebcc4d41c99f03328a63ae575430e5edc120add"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
