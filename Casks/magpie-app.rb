cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6024"
  sha256 arm:   "617224f007ae364777fa131a73b9b0d8dc0b3f4be45b171694911be5f9cef478",
         intel: "2ba4260bf2afac5a31555cb2a16ad46bb402bd786e66b0cce5577e985a7f9717"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
