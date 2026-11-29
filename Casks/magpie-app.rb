cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5066"
  sha256 arm:   "6db32925ffe5f0c2abe78b9c5e60ea5a2a3b7471c58baf11e87e1d8dc9850c24",
         intel: "73c4bab3cced3a36efb12a18001f52251023d1f70ccedb2000528d6322a00b2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
