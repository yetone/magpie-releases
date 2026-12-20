cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6863"
  sha256 arm:   "755015ef85f7672fdab5d092b8d4b318247224c4fed668436bdedbc7d214261c",
         intel: "5c53bb95396fa68a349ed9f67e79d6adfa9ef0cdc0a735abb6d8bc929fcbf84a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
