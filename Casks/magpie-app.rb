cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5717"
  sha256 arm:   "bcfb2cf2c5a2a6f2e1807c4d5d75c66c5f8a8950deee863234200f603166f675",
         intel: "722f139b4d3afc9003b1571876b74c1c6929c3adb5eec25c51869d6d318e03b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
