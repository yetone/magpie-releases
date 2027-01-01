cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8185"
  sha256 arm:   "9dcac8a40a6cabe8c4d4251662d6a0b04f5de3151534c004cb6143c995605f3a",
         intel: "aa4a66360b70a6a53eac5b749abf5e129be0350566c8cfc3bb17c2ec708fc61b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
