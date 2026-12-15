cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6546"
  sha256 arm:   "66091ed2782e271345800efd747cecd9fe17f9b2dd756a05a5dfe40f8a58d34b",
         intel: "07ac27643a296960caa155036dd4bd3615e75e4303bce294052d22c44705c8c9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
