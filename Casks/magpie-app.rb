cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5926"
  sha256 arm:   "7aedbb49f2a84c842eed7b9df2e3b9509eac8c4b13b3ab8fc564cb3a5957180d",
         intel: "9cc00cc861bf6b97584ec7a693200040705172c3225fed589d7f286951b331c9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
