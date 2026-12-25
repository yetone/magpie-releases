cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7605"
  sha256 arm:   "8d021dbf127f080b33793e7c2563bdc7da4c8f439e03236ce476868e4b7aad5a",
         intel: "e80edda31b5a954ce49eef04117e0734ab265dc5175403ec8bcea9af9902344c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
