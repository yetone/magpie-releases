cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6179"
  sha256 arm:   "82e1fa2fc4d3704a0ccb1e187f74ed87ab67c20f53bad68bb2099f1365a6033d",
         intel: "8781bb46d7e3ab0720ec641124f9eec08189b8add2f8745c6b7411a5e9c86144"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
