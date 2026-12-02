cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5395"
  sha256 arm:   "6e68d4a9e7201c57273eed48f8542b1a204408d088d715419827f8a91b4536f3",
         intel: "a75534a8806fcf2c98a4882180429673372efca950c4bc0a82bbb17653d7a686"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
