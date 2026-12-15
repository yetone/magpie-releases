cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6557"
  sha256 arm:   "0457122f04b58b8f2f14625a317202db0275c7bb533bcd669501c81c68c046e6",
         intel: "4b604643bf6d7b3f2fc0c877db594834559fca701e6bd36175b08af9e347cf57"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
