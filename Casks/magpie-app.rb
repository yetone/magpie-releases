cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5681"
  sha256 arm:   "6c6297de0a561abe5987223b4357b3421e088244ab390735a5d72f7d83714f66",
         intel: "a82c56787adca515b0ab2c358e07961551c869937dc4d22563e1abce65eec359"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
