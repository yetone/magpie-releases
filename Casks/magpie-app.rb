cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6508"
  sha256 arm:   "69ae601d6b6468663e271cda25f2c87696e06a57ed78cdeb5266237c90f3339b",
         intel: "ff866e1b81033915c3a422efbafacf6aee29d9e0e5bdddf13ed37ec52d12a5e6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
