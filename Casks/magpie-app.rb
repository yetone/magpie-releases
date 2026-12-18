cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6692"
  sha256 arm:   "e79008eaa6dc08abc1506bbcd746d7982d1e3b86a18b4bf0c4c495b8292e2792",
         intel: "9dbf5caa6891f9f5edac80339ce0eaec075ae51718f861daf7b2d365b2a200af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
