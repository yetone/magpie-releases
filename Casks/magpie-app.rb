cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6741"
  sha256 arm:   "5920a66998a4f6193175d09633257bbf736a776cc8d59b1a823f19a1328f5f9a",
         intel: "916b1316162f33214d2aad5671be871ed002bfb903ddfa844520dac28e3e8737"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
