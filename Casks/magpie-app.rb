cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6348"
  sha256 arm:   "7f0b78f6ce2e18d3f5742658f098893e264700deeb2781176c2c71e014778cb9",
         intel: "1d7e1b18f01f6ab659e4b5d837bcd465ad842be1d2e4d60cb9a66d64f2857244"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
