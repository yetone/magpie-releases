cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5092"
  sha256 arm:   "ae5ee80e7276faab7aa948f8f66facb60fbe2859d79477bd0d0a76720acb12f6",
         intel: "074eb505a07afcdf7300fc9ec45a4e3506c74c5e4196f3dc852877f514ac1c50"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
