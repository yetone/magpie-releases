cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7080"
  sha256 arm:   "80b1636612c7b5668bea4430e2c849c10da1a3db495c57b3d9993f3ec30b0a98",
         intel: "4ff4831575f1aa28167c338f86c64b26f39025e1d17c401e08fe15d833e14387"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
