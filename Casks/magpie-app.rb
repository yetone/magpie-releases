cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6809"
  sha256 arm:   "10c9cd02daad2842452bd735f5add778b4623345a0479cdb9ffddb51bc91ab03",
         intel: "ce8eeb4edd1e425b3dbd3694fe4f515b027159aba1c4b5fe6ad1488bcd7d85ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
