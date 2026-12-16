cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6608"
  sha256 arm:   "a241790c4f5d3674cfc094c9288eb22415bde9dd61515e48c073081c1782b2d1",
         intel: "a21d5e9c3878c0361c5124adec79d81b4f8c44e6565fef0d4f5d0c85ff1448de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
