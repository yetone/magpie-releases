cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5685"
  sha256 arm:   "0a4957101fca689ac1e0be4d101626f1ad2ec98fe978f536ca5786e738c0cc5e",
         intel: "c8b99052d6ff61fbb7f44797816eac0a296f022afd88b9141a9077a8775373d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
