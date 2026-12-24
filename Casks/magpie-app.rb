cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7431"
  sha256 arm:   "7f2d9df8994de6ff28641bbade6f23732f13a220d881bca80552c75f72513670",
         intel: "a2d2e236e2b6eca36f0d36b5325e3b95271a39100057c54dbbd990202a4e90bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
