cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7253"
  sha256 arm:   "0a504c0c4c73494cbccb11cc1f2f13e3aec805582d5905d0f1b865dfb78e36b9",
         intel: "8b40e7261cf6ae34897bcdf11ba2aa780e12bb599e0ec8a1152fed13a21010b2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
