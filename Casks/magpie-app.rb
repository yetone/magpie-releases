cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8063"
  sha256 arm:   "8f24d21d7bb979c594230a761d2d5f928b6bb66e9f4d19868e9d5900928547d2",
         intel: "0a4d2d72721ff6836b4d3a8b363fd213ac0e448c1ed98a44977e31c5b2ffe833"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
