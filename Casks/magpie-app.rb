cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5323"
  sha256 arm:   "fc446b1fc62bafe17444c5f873ece93d1dac49adfaa0db711dddd8d7adb2f4d7",
         intel: "1adbe1aebb2892dcc3d13532521434137929fe1d2143910e4c812a70be8997bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
