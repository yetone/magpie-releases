cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5768"
  sha256 arm:   "93e89500a13d9e9e2cc77c5270118b97b38d2409287c21e88576b120adde5a89",
         intel: "05d310727c18194f0b7726f4df6640ebb0e5e9b5ce43d7349b956f5ef6615947"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
