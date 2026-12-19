cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6744"
  sha256 arm:   "0a916d7cb9528f5c09bb74c40fe24e84288ede52622710b4cd6d9bb25c1bd7b3",
         intel: "b1612cfe62d5732f3a232310ba1f37d2932e905b73d8f43408da21ed277976a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
