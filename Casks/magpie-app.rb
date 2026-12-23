cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7130"
  sha256 arm:   "901ec75655b918d834d4f7f1d3b9b8f231f625a396c105da0efa92265cd50c72",
         intel: "38209ffb2ddf1066ff2f43896671dbe4fed20cacf8dc2677e0686ac255af0a97"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
