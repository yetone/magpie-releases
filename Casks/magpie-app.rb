cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7291"
  sha256 arm:   "a3fe1757ce0ab8bba8a007ac38bf57233ee7a1f2dec0050502eae8db8ae2d281",
         intel: "2f34304012e58e90406918cb014bd5d768675a3c5b11277bb60d8882a6f56bd0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
