cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7182"
  sha256 arm:   "0bbc371d73515671e6b72e5f519fb4306c5a793d3c678fda6613d700c7a1240b",
         intel: "297f27b326e89720264f1e6323a4e9234790e74c0088335590d21a66a88426fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
