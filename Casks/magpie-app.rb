cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5875"
  sha256 arm:   "3f97d11f871ff069a1afa6d2c255759bd38ce715482748b86e92d9bea60b5b4b",
         intel: "12f1392044eac9b888e097de83e9e54a9c98013356bab4cc0c1a34af12cf2be7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
