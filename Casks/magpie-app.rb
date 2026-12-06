cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5803"
  sha256 arm:   "7523c6af48b19f0339f6d28b592c5d8928097d8acb17d02e63e28f5188e8701e",
         intel: "b86a069541730bd103a762591217c275c708299901feb2caf7b4235c3962f406"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
