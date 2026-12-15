cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6528"
  sha256 arm:   "552a31f9e6038a9111afc7f26474000612c0f93d9b450f5d01a877c392886087",
         intel: "2b3d1173a565fcc816754424241f76e85e85027a8698f6e649cd10e74b9ae722"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
