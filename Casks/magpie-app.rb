cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6964"
  sha256 arm:   "830855e78ff6e7f86165dd30c23203fb8d95b979554a19e945763996737b2957",
         intel: "1c4f1106d1acd43b566fa78a2deffc01423b3b745da26307785545c958b0ffb0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
