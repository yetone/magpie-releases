cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7013"
  sha256 arm:   "5fd44ed53f318737750e02e4b75256797c9252ec06e2a0ed4735d8006b668690",
         intel: "591f83a289030eb511dfc78967016f9a428019ef918886bdd9fe4fc07319785f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
