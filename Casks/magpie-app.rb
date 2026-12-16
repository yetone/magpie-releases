cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6603"
  sha256 arm:   "8db74de473ee31bc1b409cc7551bc805d0f8a5dbeceec50cceb1dd0586ae198e",
         intel: "399167f961f8deff9a180d105cb39ded793c8ac33a97dea368f763b5f19b0f88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
