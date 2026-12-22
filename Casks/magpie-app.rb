cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7047"
  sha256 arm:   "dfbae1522e67118d32a7f2590550c509ac6e9dd29cee55e4e6d55e86309b743f",
         intel: "941cd8d9b0b214eee54df8a2c415b32ddbf37f3b7e499413be3ff11f35ae443a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
