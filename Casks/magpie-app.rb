cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7831"
  sha256 arm:   "14b2d264ad9f1170ba3ec524058ed833ac1552c46d4be4771c68be30dec44bc5",
         intel: "d92d19c9b20f3f119261c16b9ab75080c46447392588573bebde3ffa9b2765ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
