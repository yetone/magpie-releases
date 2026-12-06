cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5832"
  sha256 arm:   "0249c2efee90055e3f1762b448bd703c418007562e8cf21ab5db5710fe365d8b",
         intel: "ce351c631d05d0f06361c674851ed915df87362e97f85fadbdbca7df1888346e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
