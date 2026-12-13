cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6365"
  sha256 arm:   "cf2c56e6331cfcb7129da9af8e55f5bb77e6ada41cd89b331de8d4d86a3e39a7",
         intel: "3e663ab0fac36bf9d59031ce44d9d54bfbaef01ef720bbba2e56c74124895ef5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
