cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6285"
  sha256 arm:   "5596a2cda4bfd1843c95c63dcca6eccebb0ec8e00c003a7a919f425f9ce4d4cd",
         intel: "ebdb8de3bb4e0c205de315d6f23de085b6b57b239d6750e8cb639301537eb4f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
