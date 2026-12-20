cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6857"
  sha256 arm:   "c66c37b5f1d098aee973b4e476a190bb9d6000fe92686914720f8ab4a3427ba4",
         intel: "e63b2555c4007bbff6614d5440fc220e5c8f8cc121271bc7f73fa2492c0ed7f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
