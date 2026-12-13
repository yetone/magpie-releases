cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6424"
  sha256 arm:   "83a64e4700a4906b5a0bc781bf2ae828726b2373e1cbc61a7958e75ccd44b874",
         intel: "6caaf1e766504868fbf489a7ee2d95a0b0f342fa30a1f0bd8bdf45a7c328a91f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
