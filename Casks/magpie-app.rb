cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6795"
  sha256 arm:   "863cb167ea4b7a9bf833819b1482f8d2cba0b298d19de3d5319fe9de35b77dde",
         intel: "4e33cfb0233dc25263d19e1a86b004cef892df8cfc2d6c240492f8cb34e0d102"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
