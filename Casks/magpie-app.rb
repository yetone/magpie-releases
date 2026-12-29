cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8014"
  sha256 arm:   "41e5ea944cbc6ce993b0150bc8e609e7235899322c7ea63e210c20b288d0359e",
         intel: "41c756e9f48d882c335774801cf685735d2ef014995816a4403201ca95a4fded"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
