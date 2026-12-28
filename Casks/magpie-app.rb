cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7922"
  sha256 arm:   "bbc6538867720df50add9e037082692ba4b0b0fd4c93af9af1446a1d96f79207",
         intel: "6ee15723977cbd74382f4d99503e6a18e1c36a74e9a91818c3b1c84d394b342e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
