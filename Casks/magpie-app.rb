cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7765"
  sha256 arm:   "c288f79f99e188f7e00aed832cc7eeabab0ba59a30686826c3bfe65845089ced",
         intel: "24bb647def29f3bb9ff585616014d8290e13b2f8c1226bc77b2e21e950cf031e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
