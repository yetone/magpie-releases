cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6451"
  sha256 arm:   "dfe23fee0ae8a68d7e7af441fff964971c17a1041a677a1de384d1d2d26e33b1",
         intel: "d4d3c52e38c810696c28537943b1c9ad789771ce9e570e0be71af7c89f07d163"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
