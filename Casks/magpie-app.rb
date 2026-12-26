cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7730"
  sha256 arm:   "cd801915178255affbc8f17c712a6fbc2feb00c519156a5781876c8ec8f3d4a2",
         intel: "666f71544600e5014fdee118d395a25c9a22e97d5b280955513403c8bdcc4b06"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
