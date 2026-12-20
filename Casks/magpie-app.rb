cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6850"
  sha256 arm:   "792fbd51cf6430c24069235933b78cc91f8eeab8e5bd535a8e7951033afc0762",
         intel: "d79d27fda76afe3745eb92095d8a5d79c503525c5c973ae0a38bbbe3431d9c85"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
