cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6598"
  sha256 arm:   "3bb2054ef31de5c6e1b1139fc4b5f9c41d01f7ca989eabca4fe7dd6f7f619bea",
         intel: "88a48083b5ff1661115cddd96863ec0a049d9dc18975f58676e7f88ca67e4ad5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
