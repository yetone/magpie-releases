cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8226"
  sha256 arm:   "39616eb403984ee0d0620994e3e61e2a73c580d7947faa83b883f253a816c34d",
         intel: "1250ec24ed382f8c31cc71daefbed3e926c442457cf834d9c573255fca86e487"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
