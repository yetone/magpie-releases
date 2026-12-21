cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7018"
  sha256 arm:   "4e85de27e4d97bb2500aa233e50546aff52c10b154e5910dbb27054d100b15d4",
         intel: "5de964f80419c78ac1ea17ae8507d5e55180e97d3447d5fd30e4f55ada9aabd6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
