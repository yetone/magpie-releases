cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7839"
  sha256 arm:   "b3b5dbd30e663685e45dcaf19df0ba4b6457bce44862cc3f8f96e0970198a08e",
         intel: "13a1e36d3e8e0d94c276ee1add2579d2e4fa9064741d3c9822ec4e4ecacd0420"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
