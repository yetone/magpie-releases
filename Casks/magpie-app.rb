cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6057"
  sha256 arm:   "4b191a318f2ccba323a19c28241dc6cac5cbcfab4c6779d6c0f8c1454f5d1b51",
         intel: "e04139935b4c996a570d656e5d2dec417e17f73acdba220d1612b83bce74ee72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
