cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6633"
  sha256 arm:   "3a0de94419af7b3ceb88b778be4e0cd5d44d2c6b2cf89f41134babb74530e1ef",
         intel: "929980872c1e06f9dab9689fc47f78bf073eaacf4a84becb6a007378818f1643"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
