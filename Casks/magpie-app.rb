cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5117"
  sha256 arm:   "895939e765c29b4756836d8747ce5d5b5bf26d486e67c079e0a8835cbd09537f",
         intel: "2710e1a1f2a737467dc82664ae089d640bd2de253d0ee090ccf53fef532f27dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
