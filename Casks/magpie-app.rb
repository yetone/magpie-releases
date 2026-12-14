cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6471"
  sha256 arm:   "93b357701a530f1ad796fd99eec7780bba0f5f880e650ad1cf6e074dfedf2492",
         intel: "72940b839d64ad571ddf08934a830718e06e6fd3f7d7063100ed51c6fa7adaa2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
