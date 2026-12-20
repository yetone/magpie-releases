cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6854"
  sha256 arm:   "541c65c3a2c9e2a447a8349edbd885268f3ef285b9bca9298cc4306a3531d1f6",
         intel: "5b98a2f76269e3169a098f85ceae05fae11fbe9ec84aa8365fa32719345b1b71"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
