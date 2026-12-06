cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5831"
  sha256 arm:   "e9c03a5b9b0c4a34f5455338c360bea27f696c7ee17461c8f56f50372e4e7a51",
         intel: "8c9523050507173f622d0a73d9448abd1aede68c51578a88a06b16f352ad70b6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
