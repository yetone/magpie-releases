cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8121"
  sha256 arm:   "b206ab0036d485b49c3d14d99ec968def7af392d36ff6e23321e1399b9bac2e6",
         intel: "62569c41de37110b5aab2f5cea364a99fb5f9585145270e27f72a877f8974d73"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
