cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5384"
  sha256 arm:   "d97f1cb075bd039411d2c762d613d1af15095449f45106a1f8f91ac23dce4826",
         intel: "2f6d208b4c712f6efa73481393e3e9172c7de47cc47cbb37d3bbe9457314eeed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
