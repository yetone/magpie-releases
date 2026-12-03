cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5552"
  sha256 arm:   "3d8f9d4a7e510dbb847446737fcfb8341f7c2c92d922b9c13795d32a901bf458",
         intel: "4cdf5461ebbb5d0344bdd26862891fb0a9f63f20727592178f8d7b9d960c1bb1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
