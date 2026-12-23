cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7146"
  sha256 arm:   "3a2fea5acd041d9f09c8af3da7bd13d59aaa53a28f12c9eabbed25c6466eca94",
         intel: "40ec8216469f2088d4afc3badeda1b4d2ae1e107d09368b1b720a8e0b543d07b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
