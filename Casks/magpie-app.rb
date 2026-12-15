cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6551"
  sha256 arm:   "d67110d27d43a0b7ee1796e2391c6d5f42d3c60a2d062e9e915e4c17d16d1952",
         intel: "2c64213105fa9783058384ca418bc606937da539e6cb482e1333af1cd3dc62b9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
