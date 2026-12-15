cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6516"
  sha256 arm:   "804b1a323dbf4ede7891ae034c7c5fd56be19bd21792916f2f56bd2502aa09ad",
         intel: "29c08539f4db3662dc259b04780e73773a1c2f0edd92cbb496a9a520b5410e4e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
