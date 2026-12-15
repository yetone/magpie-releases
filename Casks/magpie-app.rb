cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6539"
  sha256 arm:   "38bcb5e4c44b2151c4526b365d3e9b10bc5ddf5563b07930216c0aa087f2320a",
         intel: "f3c3586dd00b9c9f2af02ea20f8562a5f8c3ace8c4adb257e908476f8b6ef047"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
