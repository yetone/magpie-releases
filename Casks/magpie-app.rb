cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5089"
  sha256 arm:   "9abe3a56bd333fc5c7ea28b0df3e63ce7904d196df6586b92fabc68c854e70f7",
         intel: "26cb419ebe79439e13d9c29d12d2240b3bae79eff4828b424f8d5250dac5c31f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
