cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7029"
  sha256 arm:   "a888b2213776187445579e2e317b2790949e8270e64a9aaf2404cf35a38f6b37",
         intel: "7b924036cfbb446f1a1fa6371420cea6afb78ccdadc907fe33852a5696d3058e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
