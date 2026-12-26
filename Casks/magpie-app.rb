cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7785"
  sha256 arm:   "a4090ea906d6734c5075cf37c7728f6e58cbdae7ae8dc4e790e81317dd0c0872",
         intel: "b98401213b92aa309a9c493285e5948deb9e18327c72cb5168c54ddf1f9c2742"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
