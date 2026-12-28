cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7936"
  sha256 arm:   "7b8b7a48957edac79dd2584fb2d441566df11cf831e405d1320d45df3cf7704c",
         intel: "b13a54308c64c90e85554557c93d962beb011331a5cf3561fe16f98054f33a81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
