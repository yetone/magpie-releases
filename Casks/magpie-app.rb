cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5305"
  sha256 arm:   "5bc287680b7d0e35a97312b0c6a15ca1af7f5fc1984c803c410822fc9be7cff6",
         intel: "59284e3ad4ad8cacf1f38e440a87ed472a3e6fd79631be7e0eb72bea2ad2decd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
