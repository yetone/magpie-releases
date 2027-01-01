cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8212"
  sha256 arm:   "cecdf1a3177e360266c944f70f3d81cfd853251966e093f670da469772c542b9",
         intel: "95c9cff785ddf6714fee368d19420336eb71fa4d326b8ed9f3a7bc50f8c1e365"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
