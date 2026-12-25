cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7603"
  sha256 arm:   "c89ac4ccf717a2214a036719a4c5aad5757d9d92644b025e7e8b887fd56a0006",
         intel: "134565a56013231255fca6ec81d740286b402853280faad10e3d564329bf9591"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
