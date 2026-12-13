cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6345"
  sha256 arm:   "1a1c6cc6e0d9f017382e87584d527ee013fd2f07ce8586659e1a6051811a6ea3",
         intel: "4ecb27ee32181e82ff1809ed2ff984df8cc53a39ab8083efd177ec6b02270381"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
