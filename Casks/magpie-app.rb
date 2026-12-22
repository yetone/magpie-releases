cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7058"
  sha256 arm:   "387a78ee16c344f361a13384d3d158835418f025961773e3eb25991153cbdcec",
         intel: "1ce6a511ee91ba5f39adafb7b4cc2d7ac4a8e8c53bf3cc2f244ababf6ad7738e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
