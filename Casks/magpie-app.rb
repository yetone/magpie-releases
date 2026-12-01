cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5321"
  sha256 arm:   "abe4c060b6934124c715467550340549dd9e2deecb1b4b4e9312316447eab0c1",
         intel: "0cf2cafef08e1e9b41a780f1957528b2dd7e1bddbaf80561bb9460ff57e7c741"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
