cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8020"
  sha256 arm:   "6ad95bf2f585d4c9ed2d548c9c596723d00da4791aa6bd870a41f534939be02b",
         intel: "b952af2e037e6b3b60e5ed50d446877bc611452edefb8e74bac87d7f826a1b20"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
