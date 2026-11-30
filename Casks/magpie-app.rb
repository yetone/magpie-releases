cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5144"
  sha256 arm:   "f50cf61f46f9ad18f5f60851b360f04ac579024eea79e1f1ee46b2f88dc4ac69",
         intel: "d98bb41042365e67f91f04b6be43ce8c67f148df686b9d5a97047641e0c96048"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
