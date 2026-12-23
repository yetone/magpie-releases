cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7143"
  sha256 arm:   "e18741d90760a13a55bd390ef868a958557b7aed496093563d44641498c17536",
         intel: "a812bcbfa9c253e28f522b4eeaa7d2b01778071f75973f1d6021daa0e168f8bd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
