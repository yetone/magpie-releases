cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5990"
  sha256 arm:   "8570ff7ef1bf131cd8af73a5ff5bfe223fa48571d600c416e5229603e88d2dba",
         intel: "a8fc87a5ca147e49acd7d0731e2d4610e9d85bffd46c609713ad46b450b5f771"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
