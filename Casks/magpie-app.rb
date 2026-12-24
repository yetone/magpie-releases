cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7470"
  sha256 arm:   "61284563a93051bc39231b31ff7c7b692f28a39d5e9f7fd3f217a5782128cc6e",
         intel: "10ef4af7ea81b35ae648fbbab0903634325b2f69941ec0b9da25cccd33e44f23"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
