cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5099"
  sha256 arm:   "47af86b0e0018764ae8d8f1609e51d2f17fd11449591c35c6814530c6b829d70",
         intel: "c8c4ef0a013a0ae79999e9b0f2b90677ca9f8874042234e4225a90604b6e74ec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
