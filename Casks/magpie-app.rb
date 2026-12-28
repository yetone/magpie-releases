cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7906"
  sha256 arm:   "c706dd5f7d3ce21556cef6a6183269f9716eb62bbceffab62bde302a88d6d9c4",
         intel: "7cd4a592fd6011078332204a92aff854b5b38a0050a51312c5525750bc0ab76c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
